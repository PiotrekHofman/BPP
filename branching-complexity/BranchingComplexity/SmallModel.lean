import BranchingComplexity.Presburger
import BranchingComplexity.Primitive

/-! Bounded exhaustive model finding for first-order Presburger formulas.
Only the numerical small-model bound is a parameter. Each nested quantifier
is handled after substituting the current assignment as literal constants. -/
namespace BranchingComplexity.Presburger.SmallModel

/-- A unary syntactic size; literal and constant multiplier values are charged
in unary. Bound blocks are charged their number of variables. -/
def termSize : Term V → Nat
  | .var _ => 1
  | .lit n => n+1
  | .plus x y => termSize x + termSize y + 1
  | .scale k x => k + termSize x + 1

def formulaSize : Formula V → Nat
  | .eq x y | .le x y => termSize x + termSize y + 1
  | .conj x y | .disj x y => formulaSize x + formulaSize y + 1
  | .neg x => formulaSize x + 1
  | .ex k x => 2*k + formulaSize x + 1

/-- Exponential tower of height n+padding, with base 2. A fixed padding
absorbs translation conventions in the published automaton-size estimate. -/
def cutoff (padding n : Nat) : Nat := Bounds.it (fun x => 2^x) (n+padding) 2

/-- A numerical bound for a smallest assignment of any satisfiable formula.
No model finder, truth predicate decision, or choice of witnesses is supplied. -/
structure Bound where
  padding : Nat
  small : ∀ {V} (names : List V) (_covers : ∀ x, x ∈ names) (p : Formula V),
    (∃ env, p.holds env) → ∃ env, (∀ x, env x ≤ cutoff padding (formulaSize p + names.length)) ∧ p.holds env

theorem cutoff_primitive (padding : Nat) : Primitive.Unary (cutoff padding) := by
  have two : Primitive.Unary (fun x => 2^x) :=
    Primitive.binary_apply (f := fun e x => x^e) Primitive.pow_pr (.proj 0) (Primitive.const_pr 1 2)
  exact Primitive.binary_apply (f := Bounds.it (fun x => 2^x)) (Primitive.iterate_pr two)
    (Primitive.binary_apply Primitive.add_pr (.proj 0) (Primitive.const_pr 1 padding))
    (Primitive.const_pr 1 2)

/-- Enumeration of the finite box on named free variables. -/
private def box [DecidableEq V] (b : Nat) : List V → List (V → Nat)
  | [] => [fun _ => 0]
  | x :: xs => (List.range (b+1)).flatMap fun n =>
      (box b xs).map fun env y => if y = x then n else env y

private theorem box_agrees [DecidableEq V] {env : V → Nat} (b : Nat) (xs : List V)
    (bound : ∀ v ∈ xs, env v ≤ b) :
    ∃ choice ∈ box b xs, ∀ v ∈ xs, choice v = env v := by
  induction xs with
  | nil => exact ⟨_,List.mem_singleton_self _,by simp⟩
  | cons x xs ih =>
    obtain ⟨tail,mem,ht⟩ := ih (fun v hv => bound v (List.mem_cons_of_mem _ hv))
    refine ⟨_, List.mem_flatMap.mpr ⟨env x,List.mem_range.mpr (Nat.lt_succ_of_le (bound x (by simp))),
      List.mem_map.mpr ⟨tail,mem,rfl⟩⟩,?_⟩
    intro v hv
    by_cases h : v = x
    · simp [h]
    · simp [h, ht v ((List.mem_cons.mp hv).resolve_left h)]

private theorem in_box [DecidableEq V] (xs : List V) (all : ∀ v, v ∈ xs)
    {env : V → Nat} {b} (h : ∀ x, env x ≤ b) : env ∈ box b xs := by
  obtain ⟨t,mem,eq⟩ := box_agrees b xs (fun x _ => h x)
  exact (funext fun x => eq x (all x)) ▸ mem

private def pairs (k : Nat) : List (PairNames k) :=
  (List.finRange k).map (fun i => (false,i)) ++ (List.finRange k).map (fun i => (true,i))

private theorem all_pairs {k} (x : PairNames k) : x ∈ pairs k := by
  rcases x with ⟨b,i⟩
  cases b <;> simp [pairs,mem_finRange]

private def specialize (p : Formula (WithPair k V)) (env : V → Nat) : Formula (PairNames k) :=
  p.sub (Sum.elim Term.var (fun v => .lit (env v)))

private theorem spec_holds (p : Formula (WithPair k V)) (env : V → Nat) (a : PairNames k → Nat) :
    (specialize p env).holds a ↔ p.holds (Sum.elim a env) := by
  rw [specialize,Formula.holds_sub]
  have eq : (fun v => ((Sum.elim Term.var (fun t => .lit (env t))) v).val a) = Sum.elim a env := by
    funext v
    cases v <;> rfl
  rw [eq]

private theorem ex_iff (p : Formula (WithPair k V)) (env : V → Nat) :
    (Formula.ex k p).holds env ↔ ∃ a : PairNames k → Nat, p.holds (Sum.elim a env) := by
  constructor
  · rintro ⟨u,v,h⟩
    exact ⟨pairEnv u v,h⟩
  · rintro ⟨a,ha⟩
    let u : Marking k := fun i => a (false,i)
    let v : Marking k := fun i => a (true,i)
    have h : pairEnv u v = a := by
      funext i; rcases i with ⟨j,t⟩; cases j <;> rfl
    exact ⟨u,v,h ▸ ha⟩

/-- The Boolean recursion descends through the original syntax. Substitution
is needed only to compute a safe numeric bound for the next finite box. -/
def eval (padding : Nat) {V} (p : Formula V) (env : V → Nat) : Bool :=
  match p with
  | .eq x y => decide (x.val env = y.val env)
  | .le x y => decide (x.val env ≤ y.val env)
  | .conj p q => eval padding p env && eval padding q env
  | .disj p q => eval padding p env || eval padding q env
  | .neg p => !eval padding p env
  | .ex k p =>
    let limit := cutoff padding (formulaSize (specialize p env) + (pairs k).length)
    (box limit (pairs k)).any fun a => eval padding p (Sum.elim a env)

theorem eval_iff (B : Bound) (p : Formula V) (env : V → Nat) : eval B.padding p env = true ↔ p.holds env := by
  induction p with
  | eq | le => simp [eval,Formula.holds]
  | conj _ _ ih ih' | disj _ _ ih ih' => simp [eval,Formula.holds,ih,ih']
  | neg _ ih => simp [eval,Formula.holds,← ih]
  | ex k p ih =>
    rw [ex_iff]
    simp only [eval,List.any_eq_true,ih]
    constructor
    · rintro ⟨a,_,h⟩; exact ⟨a,h⟩
    · rintro ⟨a,ha⟩
      obtain ⟨t,bounded,sat⟩ := B.small (pairs k) all_pairs (specialize p env)
        ⟨a,(spec_holds ..).mpr ha⟩
      exact ⟨t,in_box _ all_pairs bounded,(spec_holds ..).mp sat⟩

private def slots (m : Nat) : List (Slot m) :=
  .label :: ((List.finRange m).map Slot.source ++ (List.finRange m).map Slot.other ++ (List.finRange m).map Slot.target)

private theorem all_slots {m} (v : Slot m) : v ∈ slots m := by
  cases v <;> simp [slots,mem_finRange]

/-- Search the outer free variables, returning the first satisfying assignment. -/
def model (padding : Nat) (p : Formula (Slot m)) : Option (Slot m → Nat) :=
  (box (cutoff padding (formulaSize p + (slots m).length)) (slots m)).find? (eval padding p)

/-- A Presburger solver obtained from a uniform numerical small-model bound. -/
def solver (B : Bound) (m : Nat) : Solver m where
  model := model B.padding
  sound p env h := (eval_iff B p env).mp (List.find?_some h)
  empty p h env sat := by
    obtain ⟨t,bt,ht⟩ := B.small _ all_slots p ⟨env,sat⟩
    exact (List.find?_eq_none.mp h t (in_box _ all_slots bt)) ((eval_iff B p t).mpr ht)

end BranchingComplexity.Presburger.SmallModel
