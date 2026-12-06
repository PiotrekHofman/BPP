import BranchingComplexity.LowerBound

/-! A streaming transducer for the lower bound. On explicit graph files it is
even finite-state. Vertex declarations list the vertices including isolated
ones; all identifiers are sparse binary words, with the low bit first.
A fresh label and an old label are distinct tags in the target alphabet. -/
namespace BranchingComplexity.Logspace
open LowerBound

def bits (n : Nat) : List Bool :=
  if n = 0 then [] else decide (n%2 = 1) :: bits (n/2)
termination_by n
decreasing_by omega

def readBits : List Bool → Nat
  | [] => 0
  | b::w => (if b then 1 else 0) + 2 * readBits w

theorem readBits_bits (n : Nat) : readBits (bits n) = n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [bits]
    split <;> rename_i hz
    · simp [readBits,hz]
    · simp only [readBits, ih (n/2) (by omega), decide_eq_true_eq]
      split <;> omega

inductive Input
  | bit (b : Bool) | edge | action | target | vertex | left | right | eol
  deriving DecidableEq

inductive Output
  | bit (b : Bool) | rule | action | old | fresh | empty | singleton | left | right | one | eol
  deriving DecidableEq

inductive Control
  | idle | edge | vertex | query
  deriving DecidableEq

/-- One step reads one input character and writes at most four characters.
An old visible label a decodes to a+1; the fresh label decodes to zero. -/
def tick : Control → Input → Control × List Output
  | q, .bit b => (q, [.bit b])
  | _, .edge => (.edge,[.rule])
  | _, .action => (.edge,[.action,.old])
  | _, .target => (.edge,[.singleton])
  | _, .vertex => (.vertex,[.rule])
  | _, .left => (.query,[.left])
  | _, .right => (.query,[.right])
  | .edge, .eol => (.idle,[.eol])
  | .vertex, .eol => (.idle,[.action,.fresh,.empty,.eol])
  | .query, .eol => (.idle,[.one,.eol])
  | .idle, .eol => (.idle,[])

def after : Control → List Input → Control
  | q, [] => q
  | q, a::w => after (tick q a).1 w

/-- Output trace, equivalently concatenation of the writes of the machine. -/
def writes : Control → List Input → List Output
  | _, [] => []
  | q, a::w => (tick q a).2 ++ writes (tick q a).1 w

private theorem after_append (q u v) : after q (u++v) = after (after q u) v := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => exact ih ..

private theorem writes_append (q u v) : writes q (u++v) = writes q u ++ writes (after q u) v := by
  induction u generalizing q with
  | nil => rfl
  | cons a u ih => simp [writes,after, ih, List.append_assoc]

private theorem after_digits (q) (w : List Bool) : after q (w.map Input.bit) = q := by
  induction w with
  | nil => rfl
  | cons a w ih => simpa [after,tick] using ih

private theorem writes_digits (q) (w : List Bool) :
    writes q (w.map Input.bit) = w.map Output.bit := by
  induction w with
  | nil => rfl
  | cons a w ih => simpa [writes,tick] using congrArg (Output.bit a :: ·) ih

def inEdge (e : Edge m) : List Input :=
  [.edge] ++ (bits e.src.val).map .bit ++ [.action] ++ (bits e.act).map .bit ++
    [.target] ++ (bits e.dst.val).map .bit ++ [.eol]

def inVertex (s : Fin m) : List Input := [.vertex] ++ (bits s.val).map .bit ++ [.eol]

def inQuery (l : Bool) (s : Fin m) : List Input :=
  [if l then .left else .right] ++ (bits s.val).map .bit ++ [.eol]

def source (G : Graph m) (s t : Fin m) := G.flatMap inEdge ++
  (List.finRange m).flatMap inVertex ++ inQuery true s ++ inQuery false t

/-- Explicit syntax of the rule fragment in the image of the reduction. -/
structure RuleRecord (m : Nat) where
  src : Fin m
  label : Nat
  target : Option (Fin m)

def interpret (r : RuleRecord m) : Rule m := ⟨r.src, some r.label,
  match r.target with | none => emptyMark | some t => unitMark t⟩

def outRule (r : RuleRecord m) : List Output :=
  [.rule] ++ (bits r.src.val).map .bit ++ [.action] ++
    (match r.label with | 0 => [.fresh] | a+1 => [.old] ++ (bits a).map .bit) ++
    (match r.target with | none => [.empty] | some t => [.singleton] ++ (bits t.val).map .bit) ++ [.eol]

def outQuery (l : Bool) (s : Fin m) : List Output :=
  [if l then .left else .right] ++ (bits s.val).map .bit ++ [.one,.eol]

def edgeRule (e : Edge m) : RuleRecord m := ⟨e.src,e.act+1,some e.dst⟩
def vertexRule (s : Fin m) : RuleRecord m := ⟨s,0,none⟩
def records (G : Graph m) := G.map edgeRule ++ (List.finRange m).map vertexRule
def target (G : Graph m) (s t : Fin m) :=
  (records G).flatMap outRule ++ outQuery true s ++ outQuery false t

/-- Interpreting the generated records gives exactly the BPP of the semantic
reduction, including the terminating rule for every vertex. -/
theorem records_decode (G : Graph m) : (records G).map interpret = encode G := by
  simp only [records,encode,List.map_append,List.map_map]
  rfl

private theorem edge_done (e : Edge m) :
    after .idle (inEdge e) = .idle ∧ writes .idle (inEdge e) = outRule (edgeRule e) := by
  simp [inEdge,edgeRule,outRule,writes_append,after_append,writes_digits,after_digits,
    after,writes,tick,List.append_assoc]

private theorem vertex_done (s : Fin m) : after .idle (inVertex s) = .idle ∧
    writes .idle (inVertex s) = outRule (vertexRule s) := by
  simp [inVertex,vertexRule,outRule,writes_append,after_append,writes_digits,after_digits,
    after,writes,tick,List.append_assoc]

private theorem query_done (l : Bool) (s : Fin m) :
    after .idle (inQuery l s) = .idle ∧ writes .idle (inQuery l s) = outQuery l s := by
  cases l <;> simp [inQuery,outQuery,writes_append,after_append,writes_digits,after_digits,
    after,writes,tick,List.append_assoc]

private theorem records_done {α} {src : α → List Input} {dst : α → List Output}
    (each : ∀ a, after .idle (src a) = .idle ∧ writes .idle (src a) = dst a) (xs : List α) :
    after .idle (xs.flatMap src) = .idle ∧ writes .idle (xs.flatMap src) = xs.flatMap dst := by
  induction xs with
  | nil => exact ⟨rfl,rfl⟩
  | cons a xs ih => simp [List.flatMap_cons,after_append,writes_append,(each a).1,(each a).2,ih.1,ih.2]

theorem output_correct (G : Graph m) (s t : Fin m) :
    writes .idle (source G s t) = target G s t := by
  have edges := records_done edge_done G
  have vertices := records_done vertex_done (List.finRange m)
  simp [source,target,records,writes_append,after_append,edges.1,edges.2,vertices.1,vertices.2,
    (query_done true s).1,(query_done true s).2,(query_done false t).2,List.flatMap_append,List.flatMap_map]

/-- At each input symbol two bits of control suffice. No identifier or output
prefix is stored by the transducer, including on inputs with long labels. -/
def controlBits : Control → Bool × Bool
  | .idle => (false,false) | .edge => (false,true)
  | .vertex => (true,false) | .query => (true,true)

theorem two_bits {q r} (h : controlBits q = controlBits r) : q = r := by
  cases q <;> cases r <;> simp_all [controlBits]

theorem short_write (q a) : (tick q a).2.length ≤ 4 := by
  cases a <;> cases q <;> simp [tick]

theorem output_length (q w) : (writes q w).length ≤ 4*w.length := by
  induction w generalizing q with
  | nil => simp [writes]
  | cons a w ih =>
    simp only [writes,List.length_append,List.length_cons,Nat.mul_succ]
    have := ih (tick q a).1
    have := short_write q a
    omega

/-- Correctness at the two query markings for the actual transducer output. -/
theorem stream_reduction (G : Graph m) (s t : Fin m) :
    writes .idle (source G s t) = target G s t ∧
      (StronglyBisimilar G s t ↔
        Bisimilar ((records G).map interpret) (unitMark s) (unitMark t)) :=
  ⟨output_correct G s t, records_decode G ▸ reduction_correct G s t⟩

end BranchingComplexity.Logspace
