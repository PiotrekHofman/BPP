import BranchingComplexity.Metered
import BranchingComplexity.Primitive
import BranchingComplexity.Parikh
import BranchingComplexity.Reversible
import BranchingComplexity.SmallModel

/-! Composition for all normed grammars, with uniform (grammar-independent)
local complexity premises. Presburger compilation, CHL's semantic theorem,
and accounting for the underlying implementations enter through LocalAnalysis. -/
namespace BranchingComplexity

/-- Elias gamma length of n+1, used for binary multiplicities and list lengths. -/
private def natBits (n : Nat) := 2 * Nat.log2 (n+1) + 1

private def vectorBits (p : Marking m) := ((List.finRange m).map (fun i => natBits (p i))).sum

/-- Explicit rules: dimension in unary, action tag and binary visible label,
a fixed-width source index, and a length-prefixed list of RHS occurrences. -/
def grammarBits (G : Grammar m) : Nat :=
  m + 1 + natBits G.length + (G.map fun r =>
    (m+1) + (match r.label with | none => 1 | some a => 1 + natBits a) +
    natBits (size r.rhs) + (m+1) * size r.rhs).sum

def nodeBits (G : Grammar m) (E : Eqns m) : Nat :=
  grammarBits G + natBits E.length + (E.map (fun t => vectorBits t.1 + vectorBits t.2)).sum + 2

structure Input where
  dim : Nat
  grammar : Grammar dim
  normed : Normed grammar
  p : Marking dim
  q : Marking dim

def Input.root (i : Input) : Eqns i.dim := [(i.p,i.q)]
def Input.bits (i : Input) := nodeBits i.grammar i.root
def Input.budget (i : Input) : Budget i.dim := chlBudget (grammarBits i.grammar + 2)

private theorem bitsBounds (i : Input) : 2 ≤ i.bits ∧ i.dim ≤ i.bits := by
  simp only [Input.bits,nodeBits,grammarBits]
  omega

/-- The three external constructions are stated on their original mathematical
objects, before reduction to a congruence test or a BPP query. -/
structure Compilers where
  mutualFormula : {m : Nat} → Eqns m → Presburger.Formula (Presburger.PairNames m)
  mutualCorrect : ∀ {m} (E : Eqns m) x y,
    (mutualFormula E).holds (Presburger.pairEnv x y) ↔ Reversible.Reach E x y ∧ Reversible.Reach E y x
  parikh : {m : Nat} → Grammar m → Presburger.Formula (Presburger.PairNames m)
  parikhCorrect : ∀ {m} (G : Grammar m) x y,
    (parikh G).holds (Presburger.pairEnv x y) ↔ Parikh.Image G x y
  smallModel : Presburger.SmallModel.Bound

def Compilers.descriptions (L : Compilers) (G : Grammar m) : Presburger.Descriptions G where
  congr := L.mutualFormula
  silent := L.parikh G
  congr_iff E p q := (L.mutualCorrect E p q).trans Reversible.mutual_iff_generated
  silent_iff p q := (L.parikhCorrect G p q).trans (Parikh.image_iff_silent G p q)

def Compilers.oracle (L : Compilers) (i : Input) : SearchOracle i.grammar i.budget :=
  Presburger.oracle (L.descriptions i.grammar) (Presburger.SmallModel.solver L.smallModel i.dim) (grammarBits i.grammar + 2)

/-- The non-formalized algorithms are charged per call, before recursing.
The function raw and its primitive-recursion proof are uniform in the input.
No bound on a branch or on the total computation occurs in this interface. -/
structure LocalAnalysis where
  bounded : ∀ i : Input, BoundedResponse i.grammar i.budget
  compilers : Compilers
  own : (i : Input) → Eqns i.dim → Nat
  raw : Nat → Nat
  rawPR : Primitive.Unary raw
  next : ∀ (i : Input) {E E' : Eqns i.dim}, (compilers.oracle i).Child E' E →
    nodeBits i.grammar E' ≤ raw (nodeBits i.grammar E)
  numbers : ∀ (i : Input) {E E' : Eqns i.dim}, (compilers.oracle i).Child E' E →
    ∀ r s, (r,s) ∈ E' → max (Progress.size r) (Progress.size s) ≤ raw (nodeBits i.grammar E)
  work : ∀ (i : Input) E, own i E + 1 ≤ raw (nodeBits i.grammar E)
  width : ∀ (i : Input) E, (Runtime.children (compilers.oracle i) E).length ≤ raw (nodeBits i.grammar E)

/-- The extra unit charges the visit itself, including at a leaf. The returned
time counts exactly the local charges of the nodes visited before early exit. -/
def LocalAnalysis.run (A : LocalAnalysis) (i : Input) : Bool × Nat :=
  Runtime.metered (A.compilers.oracle i) (fun E => A.own i E + 1) i.root

def LocalAnalysis.answer (A : LocalAnalysis) (i : Input) := (A.run i).1
def LocalAnalysis.time (A : LocalAnalysis) (i : Input) := (A.run i).2

/-- Main upper bound for the actual search tree, conditional only on the
stated local procedures and CHL. Every quantified bound is uniform. -/
theorem normedBPP_complexity (A : LocalAnalysis) :
    (∀ i, A.answer i = true ↔ Bisimilar i.grammar i.p i.q) ∧
    (∃ pad, Primitive.Unary pad ∧ ∀ i, A.time i ≤ Bounds.ackermann (pad i.bits)) ∧
    (∀ m, ∃ upper, Primitive.Unary upper ∧ ∀ i, i.dim ≤ m → A.time i ≤ upper i.bits) := by
  constructor
  · intro i
    change (Runtime.metered _ _ _).1 = true ↔ _
    rw [(Runtime.metered_spec ..).1]
    exact (A.compilers.oracle i).decide_iff (A.bounded i) i.p i.q
  obtain ⟨q,hq,qm,major⟩ := Primitive.monotone_majorant A.rawPR
  obtain ⟨hg,gm,gi,room⟩ := Primitive.grow_spec hq qm
  obtain ⟨r,gr,tr⟩ := Primitive.work_majorants hg
  apply Primitive.complexity_bounds (dim := Input.dim) (initial := Input.bits)
    (h := fun n => n) (.proj 0) (r+2) (fun i => (bitsBounds i).2) (fun _ => Nat.le_refl _)
  intro i
  have two := (bitsBounds i).1
  let f := Geometry.start (nodeBits i.grammar) i.root i.bits (Nat.le_refl _) (bitsBounds i).2 (by omega)
  have ctrl : Geometry.Local (A.compilers.oracle i) (nodeBits i.grammar) q := by
    constructor
    · intro E E' z edge le
      exact Nat.le_trans (A.next i edge) (Nat.le_trans (major _) (qm le))
    · intro E E' z edge le x y hm
      exact Nat.le_trans (A.numbers i edge x y hm) (Nat.le_trans (major _) (qm le))
  have raw_bound {z n} (le : n ≤ z) : A.raw n ≤ Primitive.grow q z := by
    have := Nat.le_trans (major n) (qm le)
    have := room z
    omega
  have h := Runtime.full_tree_fast (A.compilers.oracle i) (own := fun E => A.own i E + 1)
    ctrl room gm gi (fun E _ le =>
      ⟨Nat.le_trans (A.work i E) (raw_bound le), Nat.le_trans (A.width i E) (raw_bound le)⟩)
    gr tr f two
  have idx : r+2+2*i.dim = r+1+2*i.dim+1 := by omega
  rw [idx]
  exact Nat.le_trans (Runtime.metered_spec ..).2 h

end BranchingComplexity
