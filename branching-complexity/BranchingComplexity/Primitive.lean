import BranchingComplexity.Bounds

/-! Primitive recursive functions of finite arity. Their closure properties
turn the numerical estimates into fixed-rank and uniform complexity bounds. -/
namespace BranchingComplexity.Primitive
open Bounds

abbrev Args (n : Nat) := Fin n → Nat
def push {n : Nat} (x : Nat) (v : Args n) : Args (n+1) := Fin.cases x v

def loop {n : Nat} (base : Args n → Nat) (step : Args (n+2) → Nat)
    (v : Args n) : Nat → Nat
  | 0 => base v
  | i+1 => step (push i (push (loop base step v i) v))

/-- The usual zero, successor, projection, composition and primitive recursion
schemata. For recursion the first argument is the iteration counter. -/
inductive PR : {n : Nat} → (Args n → Nat) → Prop
  | zero (n : Nat) : PR (n := n) (fun _ => 0)
  | succ : PR (n := 1) (fun v => (v 0)+1)
  | proj {n} (i : Fin n) : PR (fun v => v i)
  | comp {n k} {f : Args k → Nat} {inner : Fin k → Args n → Nat} :
      PR f → (∀ i, PR (inner i)) → PR (fun v => f (fun i => inner i v))
  | recursing {n base step} : PR base → PR step →
      PR (n := n+1) (fun v => loop base step (fun i => v i.succ) (v 0))

def Unary (f : Nat → Nat) : Prop := PR (n := 1) (fun v => f (v 0))
def Binary (f : Nat → Nat → Nat) : Prop := PR (n := 2) (fun v => f (v 0) (v 1))

theorem unary_apply {n f} {a : Args n → Nat} (hf : Unary f) (ha : PR a) :
    PR (fun v => f (a v)) := PR.comp (inner := fun _ => a) hf (fun _ => ha)

theorem binary_apply {n f} {a b : Args n → Nat} (hf : Binary f) (ha : PR a) (hb : PR b) :
    PR (fun v => f (a v) (b v)) := by
  let inner : Fin 2 → Args n → Nat := Fin.cases a (fun _ => b)
  have each (i : Fin 2) : PR (inner i) := Fin.cases ha (fun _ => hb) i
  exact PR.comp (inner := inner) hf each

private theorem binaryRec (f step : Nat → Nat → Nat) (base : Unary (f 0))
    (next : Binary step) (unfold : ∀ i x, step (f i x) x = f (i+1) x) : Binary f := by
  let b : Args 1 → Nat := fun v => f 0 (v 0)
  let s : Args 3 → Nat := fun v => step (v 1) (v 2)
  have hs : PR s := binary_apply next (.proj 1) (.proj 2)
  have eq (v : Args 1) (i : Nat) : loop b s v i = f i (v 0) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      change step (loop b s v i) (v 0) = f (i+1) (v 0)
      rw [ih, unfold]
  have h := PR.recursing (base := b) (step := s) base hs
  have E : (fun v : Args 2 => loop b s (fun i => v i.succ) (v 0)) = (fun v => f (v 0) (v 1)) :=
    funext (fun v => eq _ (v 0))
  rw [E] at h
  exact h

theorem iterate_pr {f} (hf : Unary f) : Binary (it f) :=
  binaryRec (it f) (fun y _ => f y) (.proj 0) (unary_apply hf (.proj 0)) (fun _ _ => rfl)

theorem fast_pr (r : Nat) : Unary (fast r) := by
  induction r with
  | zero => exact PR.succ
  | succ r ih => exact binary_apply (f := it (fast r)) (iterate_pr ih) PR.succ (.proj 0)

theorem const_pr (n k : Nat) : PR (n := n) (fun _ => k) := by
  induction k with
  | zero => exact PR.zero _
  | succ k ih => exact unary_apply (f := Nat.succ) PR.succ ih

theorem add_pr : Binary Nat.add :=
  binaryRec Nat.add (fun y _ => y+1) (by simpa [Unary] using (PR.proj (0 : Fin 1)))
    (unary_apply PR.succ (.proj 0)) (fun i x => by change i+x+1 = (i+1)+x; omega)

theorem mul_pr : Binary Nat.mul :=
  binaryRec Nat.mul Nat.add (by simpa [Unary] using (PR.zero 1))
    add_pr (fun _ _ => (Nat.succ_mul ..).symm)

theorem pow_pr : Binary (fun e x => x^e) :=
  binaryRec (fun e x => x^e) Nat.mul (by simpa [Unary] using (const_pr 1 1))
    mul_pr (fun _ _ => (Nat.pow_succ ..).symm)

theorem envelope_pr {g} (hg : Unary g) : Unary (treeEnvelope g) :=
  binary_apply mul_pr hg (binary_apply (f := fun e x => x^e) pow_pr (.proj 0) (unary_apply (f := Nat.succ) PR.succ hg))

private def Major {n : Nat} (f : Args n → Nat) (r : Nat) :=
  ∀ x, 2 ≤ x → ∀ v, (∀ i, v i ≤ x) → f v ≤ fast r x

private theorem major_mono {n i j} {f : Args n → Nat} (hi : Major f i) (le : i ≤ j) :
    Major f j := fun x hx v hv => Nat.le_trans (hi x hx v hv) (fast_index le x)

private theorem finite_max {n : Nat} (f : Fin n → Nat) : ∃ r, ∀ i, f i ≤ r := by
  induction n with
  | zero => exact ⟨0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨r,h⟩ := ih (fun j => f j.succ)
    exact ⟨max (f 0) r, Fin.cases (Nat.le_max_left ..) (fun i => Nat.le_trans (h i) (Nat.le_max_right ..))⟩

private theorem push_bound {n z t} {v : Args n} (hz : z ≤ t) (hv : ∀ i, v i ≤ t) :
    ∀ i, push z v i ≤ t := Fin.cases hz hv

private theorem loop_bound {n r} {base : Args n → Nat} {step : Args (n+2) → Nat}
    (hb : Major base r) (hs : Major step r) {x} (hx : 2 ≤ x) {v} (hv : ∀ i, v i ≤ x)
    {i} (hi : i ≤ x) : loop base step v i ≤ it (fast r) (i+1) x := by
  induction i with
  | zero => exact hb x hx v hv
  | succ i ih =>
    have le : x ≤ it (fast r) (i+1) x := it_infl (fast_infl r) (i+1) x
    exact hs _ (Nat.le_trans hx le) _ (push_bound (Nat.le_trans (by omega : i ≤ x) le)
      (push_bound (ih (by omega)) (fun j => Nat.le_trans (hv j) le)))

/-- Every primitive recursive function is dominated, on arguments bounded by
x ≥ 2, by one fixed finite level of the hierarchy. -/
theorem finite_majorant {n} {f : Args n → Nat} (h : PR f) :
    ∃ r, ∀ x, 2 ≤ x → ∀ v, (∀ i, v i ≤ x) → f v ≤ fast r x := by
  induction h with
  | zero => exact ⟨0, fun _ _ _ _ => Nat.zero_le _⟩
  | succ => exact ⟨0, fun _ _ _ hv => Nat.succ_le_succ (hv 0)⟩
  | proj i => exact ⟨0, fun _ _ _ hv => Nat.le_trans (hv i) (fast_infl 0 _)⟩
  | @comp n k f gs hf hgs ihf ihgs =>
    classical
    obtain ⟨outer, ho⟩ := ihf
    obtain ⟨inner, hi⟩ := finite_max (fun i => Classical.choose (ihgs i))
    let r := max outer inner
    refine ⟨r+1, ?_⟩
    intro x hx v hv
    have hg (i : Fin k) : gs i v ≤ fast r x :=
      major_mono (Classical.choose_spec (ihgs i)) (Nat.le_trans (hi i) (Nat.le_max_right ..)) x hx v hv
    have upper := major_mono ho (Nat.le_max_left outer inner) (fast r x)
      (Nat.le_trans hx (fast_infl r x)) _ hg
    exact Nat.le_trans upper (it_steps (fast_infl r) (i := 2) (j := x+1) (by omega) _)
  | @recursing n base step hb hs ihb ihs =>
    obtain ⟨rb, hb'⟩ := ihb
    obtain ⟨rs, hs'⟩ := ihs
    let r := max rb rs
    refine ⟨r+1, ?_⟩
    intro x hx v hv
    have loops := loop_bound (major_mono hb' (Nat.le_max_left rb rs))
      (major_mono hs' (Nat.le_max_right rb rs)) hx (fun i => hv i.succ) (hv 0)
    exact Nat.le_trans loops (it_steps (fast_infl r) (Nat.succ_le_succ (hv 0)) x)

theorem unary_majorant {f} (h : Unary f) : ∃ r, DominatesFrom 2 f (fast r) := by
  obtain ⟨r, hr⟩ := finite_majorant h
  exact ⟨r, fun x hx => hr x hx (fun _ => x) (fun _ => Nat.le_refl _)⟩

/-- A single rank works for both local costs in the quantitative tree theorem. -/
theorem work_majorants {g} (hg : Unary g) :
    ∃ b, DominatesFrom 2 g (fast b) ∧ DominatesFrom 2 (treeEnvelope g) (fast b) := by
  obtain ⟨r,hr⟩ := unary_majorant hg
  obtain ⟨s,hs⟩ := unary_majorant (envelope_pr hg)
  exact ⟨max r s, fun x hx => Nat.le_trans (hr x hx) (fast_index (Nat.le_max_left ..) x),
    fun x hx => Nat.le_trans (hs x hx) (fast_index (Nat.le_max_right ..) x)⟩

theorem fixed_rank {time h : Nat → Nat} {r : Nat} (hh : Unary h) (bound : ∀ n, time n ≤ fast r (h n)) :
    ∃ upper, Unary upper ∧ ∀ n, time n ≤ upper n :=
  ⟨fun n => fast r (h n), unary_apply (fast_pr r) hh, bound⟩

/-- Uniform input encoding: the same constants and primitive recursive
initial bound must work for every instance. Both complexity bounds are
stated as existence of a genuine primitive recursive unary majorant/padding. -/
theorem complexity_bounds {ι : Type} {bits dim cost initial : ι → Nat}
    {h : Nat → Nat} (hh : Unary h) (c : Nat)
    (dimension : ∀ i, dim i ≤ bits i) (input : ∀ i, initial i ≤ h (bits i))
    (runtime : ∀ i, cost i ≤ fast (c+2*dim i) (initial i)) :
    (∃ pad, Unary pad ∧ ∀ i, cost i ≤ ackermann (pad (bits i))) ∧
    (∀ m, ∃ upper, Unary upper ∧ ∀ i, dim i ≤ m → cost i ≤ upper (bits i)) := by
  let pad := fun n => c + 2*n + h n
  have hp : Unary pad := binary_apply add_pr
    (binary_apply add_pr (const_pr 1 c) (binary_apply mul_pr (const_pr 1 2) (.proj 0))) hh
  constructor
  · refine ⟨pad, hp, fun i => ?_⟩
    have d := dimension i
    have hi := input i
    have rank : c+2*dim i ≤ pad (bits i) := by dsimp [pad]; omega
    have arg : initial i ≤ pad (bits i) := by dsimp [pad]; omega
    exact Nat.le_trans (runtime i) (Nat.le_trans (fast_index rank _) (fast_arg _ arg))
  · intro m
    refine ⟨fun n => fast (c+2*m) (h n), unary_apply (fast_pr (c+2*m)) hh, fun i hm => ?_⟩
    exact Nat.le_trans (runtime i) (Nat.le_trans
      (fast_index (by omega : c+2*dim i ≤ c+2*m) _) (fast_arg _ (input i)))

/-- A monotone primitive recursive size control can be selected from any
primitive recursive majorant, including at the exceptional arguments 0,1. -/
theorem monotone_majorant {f : Nat → Nat} (hl : Unary f) :
    ∃ q, Unary q ∧ Increasing q ∧ ∀ z, f z ≤ q z := by
  obtain ⟨r, hr⟩ := finite_majorant hl
  let q := fun z => fast r (z+2)
  have hq : Unary q := unary_apply (f := fast r) (fast_pr r)
    (binary_apply add_pr (.proj 0) (const_pr 1 2))
  refine ⟨q,hq,fun ⦃_ _⦄ h => fast_arg r (by omega),?_⟩
  intro z
  exact hr (z+2) (by omega) (fun _ => z) (fun _ => by change z ≤ z+2; omega)

/-- Scalar update for one geometric splitting step. -/
def grow (q : Nat → Nat) (z : Nat) := (z+1)*(q z+1)

theorem grow_spec {q : Nat → Nat} (hq : Unary q) (qm : Increasing q) :
    Unary (grow q) ∧ Increasing (grow q) ∧ Inflates (grow q) ∧
    ∀ z, z+1+z*q z+q z ≤ grow q z := by
  have room (z : Nat) : z+1+z*q z+q z ≤ grow q z := by
    simp only [grow, Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
    omega
  refine ⟨binary_apply mul_pr PR.succ (unary_apply (f := Nat.succ) PR.succ hq),?_,?_,room⟩
  · intro x y le
    exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.succ_le_succ le))
      (Nat.mul_le_mul_left _ (Nat.succ_le_succ (qm le)))
  · intro z; have := room z; omega

end BranchingComplexity.Primitive
