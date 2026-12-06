import BranchingComplexity.Search

/-! # The global Presburger query

A quantified block binds two finite vectors of natural numbers. This abbreviates
a finite block of ordinary existential quantifiers. Substitution below is
capture-avoiding. The only external formula descriptions are silent BPP
reachability and mutual reachability of the reversible equation net. -/
namespace BranchingComplexity.Presburger

inductive Term (V : Type) where
  | var (name : V)
  | lit (n : Nat)
  | plus (x y : Term V)
  | scale (k : Nat) (x : Term V)

def Term.val (env : V → Nat) : Term V → Nat
  | .var v => env v
  | .lit n => n
  | .plus x y => x.val env + y.val env
  | .scale k x => k * x.val env

def Term.sub (f : V → Term W) : Term V → Term W
  | .var x => f x
  | .lit n => .lit n
  | .plus x y => .plus (x.sub f) (y.sub f)
  | .scale k x => .scale k (x.sub f)

theorem Term.val_sub (x : Term V) (f : V → Term W) (env : W → Nat) :
    (x.sub f).val env = x.val (fun v => (f v).val env) := by
  induction x <;> simp_all [val,sub]

abbrev PairNames (k : Nat) := Bool × Fin k
abbrev WithPair (k : Nat) (V : Type) := Sum (PairNames k) V

def pairEnv (u v : Marking k) : PairNames k → Nat
  | (false,i) => u i
  | (true,i) => v i

inductive Formula : Type → Type 1 where
  | eq {V} (x y : Term V) : Formula V
  | le {V} (x y : Term V) : Formula V
  | conj {V} (x y : Formula V) : Formula V
  | disj {V} (x y : Formula V) : Formula V
  | neg {V} (x : Formula V) : Formula V
  | ex {V} (k : Nat) (body : Formula (WithPair k V)) : Formula V

def Formula.holds (env : V → Nat) : Formula V → Prop
  | .eq x y => x.val env = y.val env
  | .le x y => x.val env ≤ y.val env
  | .conj x y => x.holds env ∧ y.holds env
  | .disj x y => x.holds env ∨ y.holds env
  | .neg x => ¬ x.holds env
  | .ex _ p => ∃ u v, p.holds (Sum.elim (pairEnv u v) env)

def weaken (k : Nat) (x : Term V) : Term (WithPair k V) := x.sub (fun v => .var (.inr v))

private def liftSub (k : Nat) (f : V → Term W) :
    WithPair k V → Term (WithPair k W)
  | .inl v => .var (.inl v)
  | .inr v => weaken k (f v)

def Formula.sub {V W} (f : V → Term W) : Formula V → Formula W
  | .eq x y => .eq (x.sub f) (y.sub f)
  | .le x y => .le (x.sub f) (y.sub f)
  | .conj x y => .conj (x.sub f) (y.sub f)
  | .disj x y => .disj (x.sub f) (y.sub f)
  | .neg x => .neg (x.sub f)
  | .ex k p => .ex k (p.sub (liftSub k f))

@[simp] theorem val_weaken (x : Term V) (u v : Marking m) (env : V → Nat) :
    (weaken m x).val (Sum.elim (pairEnv u v) env) = x.val env := by
  simp [weaken,Term.val_sub,Term.val]

theorem Formula.holds_sub (p : Formula V) (f : V → Term W) (env : W → Nat) :
    (p.sub f).holds env ↔ p.holds (fun v => (f v).val env) := by
  induction p generalizing W with
  | eq | le => simp [sub,holds,Term.val_sub]
  | conj _ _ ih ih' | disj _ _ ih ih' => simp [sub,holds,ih,ih']
  | neg _ ih => simp [sub,holds,ih]
  | ex k p ih =>
    simp only [sub,holds]
    apply exists_congr
    intro u
    apply exists_congr
    intro v
    rw [ih]
    have envEq : (fun a => (liftSub k f a).val (Sum.elim (pairEnv u v) env)) =
        Sum.elim (pairEnv u v) (fun i => (f i).val env) := by
      funext a
      cases a with
      | inl i => rfl
      | inr i => exact val_weaken (f i) u v env
    rw [envEq]

abbrev VecTerm (m : Nat) (V : Type) := Fin m → Term V
def readVec (x : VecTerm m V) (env : V → Nat) : Marking m := fun i => (x i).val env

private def allF (l : List α) (f : α → Formula V) : Formula V :=
  l.foldr (fun a s => .conj (f a) s) (.eq (.lit 0) (.lit 0))

private def anyF (l : List α) (f : α → Formula V) : Formula V :=
  l.foldr (fun a s => .disj (f a) s) (.eq (.lit 0) (.lit 1))

private theorem allF_iff {l : List α} {f : α → Formula V} {env} :
    (allF l f).holds env ↔ ∀ a ∈ l, (f a).holds env := by
  induction l with
  | nil => simp [allF,Formula.holds,Term.val]
  | cons a l ih =>
    change ((f a).holds env ∧ (allF l f).holds env) ↔ _
    simp [ih]

private theorem anyF_iff {l : List α} {f : α → Formula V} {env} :
    (anyF l f).holds env ↔ ∃ a ∈ l, (f a).holds env := by
  induction l with
  | nil => simp [anyF,Formula.holds,Term.val]
  | cons a l ih =>
    change ((f a).holds env ∨ (anyF l f).holds env) ↔ _
    simp [ih]

def labelCode : Label → Nat
  | none => 0
  | some a => a+1

def readLabel : Nat → Label
  | 0 => none
  | a+1 => some a

private theorem labelCode_read (a : Nat) : labelCode (readLabel a) = a := by cases a <;> rfl
private theorem readLabel_code (a : Label) : readLabel (labelCode a) = a := by cases a <;> rfl

private def stepF (G : Grammar m) (p : VecTerm m V) (a : Term V) (q : VecTerm m V) : Formula V :=
  anyF G fun r => .conj (.eq (.lit (labelCode r.label)) a)
    (.ex m (allF (List.finRange m) fun i =>
      let c := Term.var (.inl (false,i))
      .conj (.eq (weaken m (p i)) (.plus (.lit (unitMark r.src i)) c))
            (.eq (weaken m (q i)) (.plus (.lit (r.rhs i)) c))))

private theorem stepF_iff (G : Grammar m) (p : VecTerm m V) (a : Term V) (q : VecTerm m V)
    (env : V → Nat) : (stepF G p a q).holds env ↔
      Step G (readVec p env) (readLabel (a.val env)) (readVec q env) := by
  simp only [stepF,anyF_iff,Formula.holds,Term.val,allF_iff,mem_finRange,forall_const,
    val_weaken,Sum.elim_inl,pairEnv]
  constructor
  · rintro ⟨r,hr,ha,c,_,hc⟩
    refine ⟨r,hr,?_,c,funext (fun i => (hc i).1),funext (fun i => (hc i).2)⟩
    rw [←ha,readLabel_code]
  · rintro ⟨r,hr,ha,c,hp,hq⟩
    exact ⟨r,hr,by rw [ha,labelCode_read],c,c,fun i => ⟨congrFun hp i,congrFun hq i⟩⟩

/-- Two descriptions with exactly two free vectors: Leroux for the generated
congruence, and the Parikh formula for silent reachability. -/
structure Descriptions (G : Grammar m) where
  congr : Eqns m → Formula (PairNames m)
  silent : Formula (PairNames m)
  congr_iff : ∀ E p q, (congr E).holds (pairEnv p q) ↔ Generated E p q
  silent_iff : ∀ p q, silent.holds (pairEnv p q) ↔ Silent G p q

private def atPair (f : Formula (PairNames m)) (p q : VecTerm m V) : Formula V :=
  f.sub fun t => if t.1 then q t.2 else p t.2

private theorem atPair_iff (f : Formula (PairNames m)) (p q : VecTerm m V) (env : V → Nat) :
    (atPair f p q).holds env ↔ f.holds (pairEnv (readVec p env) (readVec q env)) := by
  rw [atPair,Formula.holds_sub]
  have h : (fun t : PairNames m => (if t.1 then q t.2 else p t.2).val env) =
      pairEnv (readVec p env) (readVec q env) := by
    funext t
    rcases t with ⟨s,i⟩
    cases s <;> rfl
  rw [h]

inductive Slot (m : Nat) where
  | source (i : Fin m)
  | other (i : Fin m)
  | target (i : Fin m)
  | label
  deriving DecidableEq

def readAttack (env : Slot m → Nat) : Attack m :=
  ⟨fun i => env (.source i), fun i => env (.other i), readLabel (env .label), fun i => env (.target i)⟩

private def writeAttack (k : Attack m) : Slot m → Nat
  | .source i => k.p i
  | .other i => k.q i
  | .label => labelCode k.a
  | .target i => k.dest i

private theorem read_write (k : Attack m) : readAttack (writeAttack k) = k := by
  cases k
  simp [readAttack,writeAttack,readLabel_code]

private def sumTerm (xs : List (Term V)) := xs.foldr Term.plus (.lit 0)

private theorem val_sum (xs : List (Term V)) (env : V → Nat) :
    (sumTerm xs).val env = (xs.map (Term.val env)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg (x.val env + ·) ih

private def sizeTerm (p : VecTerm m V) := sumTerm ((List.finRange m).map p)

private theorem val_size (p : VecTerm m V) (env : V → Nat) :
    (sizeTerm p).val env = size (readVec p env) := by
  rw [sizeTerm,val_sum,List.map_map]
  rfl

private def limit (d : Nat) (p p' : VecTerm m V) : Term V :=
  .plus (.scale (d ^ (m-1)) (.plus (sizeTerm p) (sizeTerm p'))) (.lit d)

private theorem val_limit (d : Nat) (p p' : VecTerm m V) (env : V → Nat) :
    (limit d p p').val env = chlBudget d (readVec p env) (readVec p' env) := by
  simp [limit,Term.val,val_size,chlBudget]

private def vecEq (u v : VecTerm m V) : Formula V :=
  allF (List.finRange m) fun i => .eq (u i) (v i)

private theorem vecEq_iff (u v : VecTerm m V) (env : V → Nat) :
    (vecEq u v).holds env ↔ readVec u env = readVec v env := by
  simp only [vecEq,allF_iff,Formula.holds,mem_finRange,forall_const]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

private def boundedF {G : Grammar m} (D : Descriptions G) (d : Nat)
    (p q p' u v : VecTerm m V) (a : Term V) : Formula V :=
  .conj (.conj (atPair D.silent q u)
    (.disj (stepF G u a v) (.conj (.eq a (.lit 0)) (vecEq u v))))
    (.conj (.le (sizeTerm u) (limit d p p')) (.le (sizeTerm v) (limit d p p')))

private theorem zeroLabel (l : Nat) : (l = 0) ↔ readLabel l = none := by
  cases l <;> simp [readLabel]

private theorem boundedF_iff {G : Grammar m} (D : Descriptions G) (d : Nat)
    (p q p' u v : VecTerm m V) (a : Term V) (env : V → Nat) :
    (boundedF D d p q p' u v a).holds env ↔
      BoundedReply G (chlBudget d) ⟨readVec p env,readVec q env,readLabel (a.val env),readVec p' env⟩
        (readVec u env,readVec v env) := by
  simp only [boundedF,Formula.holds,atPair_iff,D.silent_iff,stepF_iff,vecEq_iff,Term.val,
    val_size,val_limit,zeroLabel,BoundedReply,Response]

/-- Test the two equations after quantifying the two possible reply endpoints. -/
private def matched {G : Grammar m} (D : Descriptions G) (d : Nat) (E : Eqns m) :
    Formula (Slot m) :=
  let p : VecTerm m (WithPair m (Slot m)) := fun i => .var (.inr (.source i))
  let q : VecTerm m (WithPair m (Slot m)) := fun i => .var (.inr (.other i))
  let dest : VecTerm m (WithPair m (Slot m)) := fun i => .var (.inr (.target i))
  let u : VecTerm m (WithPair m (Slot m)) := fun i => .var (.inl (false,i))
  let v : VecTerm m (WithPair m (Slot m)) := fun i => .var (.inl (true,i))
  .ex m (.conj (boundedF D d p q dest u v (.var (.inr .label)))
    (.conj (atPair (D.congr E) p u) (atPair (D.congr E) dest v)))

private theorem matched_iff {G : Grammar m} (D : Descriptions G) (d : Nat) (E : Eqns m)
    (env : Slot m → Nat) :
    (matched D d E).holds env ↔ ∃ t, BoundedReply G (chlBudget d) (readAttack env) t ∧
        Matches (Generated E) (readAttack env) t := by
  simp only [matched,Formula.holds,boundedF_iff,atPair_iff,D.congr_iff]
  constructor
  · rintro ⟨u,v,hr,pre,post⟩
    exact ⟨(u,v),hr,pre,post⟩
  · rintro ⟨⟨u,v⟩,hr,pre,post⟩
    exact ⟨u,v,hr,pre,post⟩

def defectFormula {G : Grammar m} (D : Descriptions G) (d : Nat) (E : Eqns m) :
    Formula (Slot m) :=
  let p : VecTerm m (Slot m) := fun i => .var (.source i)
  .conj (atPair (D.congr E) p (fun i => .var (.other i)))
    (.conj (stepF G p (.var .label) (fun i => .var (.target i))) (.neg (matched D d E)))

theorem defectFormula_iff {G : Grammar m} (D : Descriptions G) (d : Nat) (E : Eqns m)
    (env : Slot m → Nat) :
    (defectFormula D d E).holds env ↔ Defect G (chlBudget d) E (readAttack env) := by
  simp only [defectFormula,Formula.holds,atPair_iff,D.congr_iff,stepF_iff,matched_iff]
  constructor
  · rintro ⟨he,hs,hn⟩
    exact ⟨he,hs,fun t ht hm => hn ⟨t,ht,hm⟩⟩
  · rintro ⟨he,hs,hn⟩
    exact ⟨he,hs,fun ⟨t,ht,hm⟩ => hn t ht hm⟩

/-- An effective model finder for ordinary Presburger arithmetic on the
finite free signature used by this input. The output encodes concrete numbers. -/
structure Solver (m : Nat) where
  model : Formula (Slot m) → Option (Slot m → Nat)
  sound : ∀ F env, model F = some env → F.holds env
  empty : ∀ F, model F = none → ∀ env, ¬ F.holds env

private def closedSilent {G : Grammar m} (D : Descriptions G) (p q : Marking m) : Formula (Slot m) :=
  atPair D.silent (fun i => .lit (p i)) (fun i => .lit (q i))

private theorem closedSilent_iff {G : Grammar m} (D : Descriptions G) (p q : Marking m)
    (env : Slot m → Nat) : (closedSilent D p q).holds env ↔ Silent G p q := by
  exact (atPair_iff ..).trans (D.silent_iff p q)

def silentTest {G : Grammar m} (D : Descriptions G) (S : Solver m) : SilentTest G where
  test p q := (S.model (closedSilent D p q)).isSome
  correct p q := by
    cases h : S.model (closedSilent D p q) with
    | none =>
      simpa using fun hs => S.empty _ h (fun _ => 0) ((closedSilent_iff ..).mpr hs)
    | some env =>
      simpa using (closedSilent_iff ..).mp (S.sound _ env h)

/-- The global oracle and the list of legal replies follow from two relation
descriptions and a single Presburger model-finding routine. -/
def oracle {G : Grammar m} (D : Descriptions G) (S : Solver m) (d : Nat) :
    SearchOracle G (chlBudget d) :=
  SearchOracle.ofTests (silentTest D S) (fun E => (S.model (defectFormula D d E)).map readAttack)
    (by
      intro E k h
      cases hm : S.model (defectFormula D d E) with
      | none => simp [hm] at h
      | some env =>
        change (S.model (defectFormula D d E)).map readAttack = some k at h
        rw [hm] at h
        have eq : readAttack env = k := Option.some.inj h
        subst k
        exact (defectFormula_iff D d E env).mp (S.sound _ _ hm))
    (by
      intro E h k defect
      cases hm : S.model (defectFormula D d E) with
      | some env => simp [hm] at h
      | none =>
        apply S.empty _ hm (writeAttack k)
        apply (defectFormula_iff ..).mpr
        rwa [read_write])

end BranchingComplexity.Presburger
