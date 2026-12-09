import BranchingComplexity.Dickson

/-! A strict extension of a congruence loses a smallest representative.
The order is by token count, then lexicographic on the coordinates. -/
namespace BranchingComplexity.Progress

abbrev Vec (m : Nat) := Fin m → Nat

def plus {m} (x c : Vec m) : Vec m := fun i => x i + c i
def Below {m} (x y : Vec m) : Prop := ∀ i, x i ≤ y i
private def tail {m} (x : Vec (m + 1)) : Vec m := fun i => x i.succ

def size : {m : Nat} → Vec m → Nat
  | 0, _ => 0
  | _ + 1, x => x 0 + size (tail x)

theorem size_eq_sum {m} (x : Vec m) : size x = ((List.finRange m).map x).sum := by
  induction m with
  | zero => rfl
  | succ n ih =>
    rw [List.finRange_succ, List.map_cons, List.map_map, List.sum_cons]
    exact congrArg (x 0 + ·) (ih (tail x))

theorem coord_le_size {m} (x : Vec m) (i : Fin m) : x i ≤ size x := by
  induction m with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases (motive := fun i => x i ≤ size x) ?_ ?_ i
    · change x 0 ≤ x 0 + size (tail x)
      omega
    · intro j
      have h := ih (tail x) j
      change tail x j ≤ x 0 + size (tail x)
      omega

private def lexLt : {m : Nat} → Vec m → Vec m → Prop
  | 0, _, _ => False
  | _ + 1, x, y => x 0 < y 0 ∨ (x 0 = y 0 ∧ lexLt (tail x) (tail y))

def Earlier {m} (x y : Vec m) : Prop :=
  size x < size y ∨ (size x = size y ∧ lexLt x y)

private theorem size_plus {m} (x c : Vec m) : size (plus x c) = size x + size c := by
  induction m with
  | zero => rfl
  | succ n ih =>
    change x 0 + c 0 + size (plus (tail x) (tail c)) =
      (x 0 + size (tail x)) + (c 0 + size (tail c))
    rw [ih]
    omega

private theorem lex_translate {m} (x y c : Vec m) (h : lexLt x y) :
    lexLt (plus x c) (plus y c) := by
  induction m with
  | zero => exact h
  | succ n ih =>
    rcases h with lt | ⟨eq, lt⟩
    · exact Or.inl (Nat.add_lt_add_right lt _)
    · exact Or.inr ⟨congrArg (· + c 0) eq, ih _ _ _ lt⟩

theorem earlier_translate {m} {x y : Vec m} (c : Vec m) (h : Earlier x y) :
    Earlier (plus x c) (plus y c) := by
  unfold Earlier at *
  rw [size_plus, size_plus]
  rcases h with lt | ⟨eq, lt⟩
  · exact Or.inl (Nat.add_lt_add_right lt _)
  · exact Or.inr ⟨congrArg (· + size c) eq, lex_translate x y c lt⟩

private theorem lex_compare {m} (x y : Vec m) (ne : x ≠ y) :
    lexLt x y ∨ lexLt y x := by
  induction m with
  | zero => exact False.elim (ne (funext fun i => Fin.elim0 i))
  | succ n ih =>
    rcases Nat.lt_trichotomy (x 0) (y 0) with lt | eq | gt
    · exact Or.inl (Or.inl lt)
    · have diff : tail x ≠ tail y := by
        intro same
        apply ne
        funext i
        exact Fin.cases (motive := fun j => x j = y j) eq (fun j => congrFun same j) i
      rcases ih _ _ diff with lt | gt
      · exact Or.inl (Or.inr ⟨eq, lt⟩)
      · exact Or.inr (Or.inr ⟨eq.symm, gt⟩)
    · exact Or.inr (Or.inl gt)

private theorem earlier_compare {m} (x y : Vec m) (ne : x ≠ y) : Earlier x y ∨ Earlier y x := by
  rcases Nat.lt_trichotomy (size x) (size y) with lt | eq | gt
  · exact Or.inl (Or.inl lt)
  · rcases lex_compare x y ne with lt | gt
    · exact Or.inl (Or.inr ⟨eq, lt⟩)
    · exact Or.inr (Or.inr ⟨eq.symm, gt⟩)
  · exact Or.inr (Or.inl gt)

private theorem least_nat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ t, P t → ¬ t < n := by
  classical
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases small : ∃ t, t < n ∧ P t
    · obtain ⟨t, lt, ht⟩ := small
      exact ih t lt ht
    · exact ⟨n, hn, fun t ht lt => small ⟨t, lt, ht⟩⟩

private theorem least_lex {m} (P : Vec m → Prop) (h : ∃ x, P x) :
    ∃ x, P x ∧ ∀ y, P y → ¬ lexLt y x := by
  induction m with
  | zero =>
    obtain ⟨x, hx⟩ := h
    exact ⟨x, hx, fun _ _ lt => lt⟩
  | succ n ih =>
    obtain ⟨h0, ⟨z, hz, ez⟩, min0⟩ :=
      least_nat (fun k => ∃ x, P x ∧ x 0 = k) (h.elim fun x hx => ⟨x 0, x, hx, rfl⟩)
    let T : Vec n → Prop := fun u => ∃ x, P x ∧ x 0 = h0 ∧ tail x = u
    obtain ⟨u, ⟨x, hx, ex, tx⟩, mint⟩ := ih T ⟨tail z, z, hz, ez, rfl⟩
    refine ⟨x, hx, ?_⟩
    intro y hy lt
    rcases lt with head | ⟨eq, tailLt⟩
    · exact min0 (y 0) ⟨y, hy, rfl⟩ (ex ▸ head)
    · exact mint (tail y) ⟨y, hy, eq.trans ex, rfl⟩ (tx ▸ tailLt)

private theorem least_earlier {m} (P : Vec m → Prop) (h : ∃ x, P x) :
    ∃ x, P x ∧ ∀ y, P y → ¬ Earlier y x := by
  obtain ⟨d, ⟨z, hz, ez⟩, mind⟩ :=
    least_nat (fun d => ∃ x, P x ∧ size x = d) (h.elim fun x hx => ⟨size x, x, hx, rfl⟩)
  obtain ⟨x, ⟨hx, ex⟩, minx⟩ :=
    least_lex (fun y => P y ∧ size y = d) ⟨z, hz, ez⟩
  refine ⟨x, hx, ?_⟩
  intro y hy early
  rcases early with lt | ⟨eq, lt⟩
  · exact mind (size y) ⟨y, hy, rfl⟩ (ex ▸ lt)
  · exact minx y ⟨hy, eq.trans ex⟩ lt

/-- Membership means that the vector already has a strictly earlier representative. -/
def Nonminimal {m} (C : Vec m → Vec m → Prop) (x : Vec m) : Prop :=
  ∃ y, Earlier y x ∧ C y x

theorem nonminimal_mono {m} {C D : Vec m → Vec m → Prop}
    (inc : ∀ a b, C a b → D a b) {x} (h : Nonminimal C x) : Nonminimal D x := by
  obtain ⟨y, before, same⟩ := h
  exact ⟨y, before, inc _ _ same⟩

theorem nonminimal_upward {m} {C : Vec m → Vec m → Prop}
    (add : ∀ x y c, C x y → C (plus x c) (plus y c))
    {x z} (hx : Nonminimal C x) (h : Below x z) : Nonminimal C z := by
  let c : Vec m := fun i => z i - x i
  have shift : plus x c = z := by
    funext i
    change x i + (z i - x i) = z i
    have := h i
    omega
  obtain ⟨y, lt, eq⟩ := hx
  exact shift ▸ (show Nonminimal C (plus x c) from
    ⟨plus y c, earlier_translate _ lt, add _ _ _ eq⟩)

private theorem minimum_in_class {m} {C : Vec m → Vec m → Prop}
    (e : Equivalence C) (r : Vec m) :
    ∃ x, C x r ∧ ¬ Nonminimal C x ∧ size x ≤ size r := by
  obtain ⟨x, xr, minx⟩ := least_earlier (fun x => C x r) ⟨r, e.refl r⟩
  refine ⟨x, xr, ?_, ?_⟩
  · rintro ⟨y, lt, yx⟩
    exact minx y (e.trans yx xr) lt
  · have h : ¬ size r < size x := fun lt => minx r (e.refl r) (Or.inl lt)
    omega

/-- One newly identified pair suffices. The resulting witness is bounded in
token count by the larger side of that particular pair. -/
theorem fresh_witness {m} {C D : Vec m → Vec m → Prop}
    (ec : Equivalence C) (ed : Equivalence D) (inc : ∀ a b, C a b → D a b)
    {r s} (newEq : D r s) (fresh : ¬ C r s) :
    ∃ x, ¬ Nonminimal C x ∧ Nonminimal D x ∧ size x ≤ max (size r) (size s) := by
  obtain ⟨x, xr, mx, bx⟩ := minimum_in_class ec r
  obtain ⟨y, ys, my, by'⟩ := minimum_in_class ec s
  have distinct : x ≠ y := by
    intro eq
    exact fresh (ec.trans (ec.symm xr) (eq ▸ ys))
  have xy : D x y := ed.trans (inc _ _ xr) (ed.trans newEq (ed.symm (inc _ _ ys)))
  rcases earlier_compare x y distinct with lt | gt
  · exact ⟨y, my, ⟨x, lt, xy⟩, Nat.le_trans by' (Nat.le_max_right ..)⟩
  · exact ⟨x, mx, ⟨y, gt, ed.symm xy⟩, Nat.le_trans bx (Nat.le_max_left ..)⟩

/-- If each step puts a new vector in the upward-closed set, earlier
witnesses cannot be below later ones. This also applies to every prefix. -/
theorem witnesses_bad {m} (C : Nat → Vec m → Vec m → Prop)
    (add : ∀ i x y c, C i x y → C i (plus x c) (plus y c))
    (inc : ∀ i a b, C i a b → C (i+1) a b)
    (w : Nat → Vec m) (outside : ∀ i, ¬ Nonminimal (C i) (w i))
    (inside : ∀ i, Nonminimal (C (i+1)) (w i)) :
    ∀ i j, i < j → ¬ Below (w i) (w j) := by
  intro i j lt below
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le lt
  have inherited : ∀ n, Nonminimal (C (i+1+n)) (w i) := by
    intro n
    induction n with
    | zero => exact inside i
    | succ n ih => exact nonminimal_mono (inc (i+1+n)) ih
  have older : Nonminimal (C j) (w i) := hk ▸ inherited k
  exact outside j (nonminimal_upward (add j) older below)

private theorem next_inaccessible {S : Type u} {R : S → S → Prop} {s : S}
    (h : ¬ Acc R s) : ∃ t, R t s ∧ ¬ Acc R t := by
  apply Classical.byContradiction
  intro no
  exact h (.intro s (fun t step => Classical.byContradiction (fun bad => no ⟨t, step, bad⟩)))

private theorem inaccessible_chain {S : Type u} {R : S → S → Prop} {s : S}
    (h : ¬ Acc R s) : ∃ f : Nat → S, ∀ i, R (f (i+1)) (f i) := by
  classical
  let next (b : {t : S // ¬ Acc R t}) : {t : S // ¬ Acc R t} :=
    ⟨Classical.choose (next_inaccessible b.property), (Classical.choose_spec (next_inaccessible b.property)).2⟩
  let f : Nat → {t : S // ¬ Acc R t} := fun i => Nat.rec ⟨s,h⟩ (fun _ b => next b) i
  exact ⟨fun i => (f i).val, fun i => (Classical.choose_spec (next_inaccessible (f i).property)).1⟩

/-- An edge goes from old node S to new node T, written R T S to match
Lean's well-founded recursion. Strict inclusion is witnessed by an actual pair. -/
theorem wellFounded_of_progress {S : Type u} {m : Nat} (R : S → S → Prop)
    (C : S → Vec m → Vec m → Prop)
    (eqv : ∀ s, Equivalence (C s))
    (add : ∀ s x y c, C s x y → C s (plus x c) (plus y c))
    (inc : ∀ {s t}, R t s → ∀ x y, C s x y → C t x y)
    (fresh : ∀ {s t}, R t s → ∃ x y, C t x y ∧ ¬ C s x y) :
    WellFounded R := by
  classical
  constructor
  intro s
  apply Classical.byContradiction
  intro inaccessible
  obtain ⟨f, step⟩ := inaccessible_chain inaccessible
  have pick (i : Nat) : ∃ w, ¬ Nonminimal (C (f i)) w ∧ Nonminimal (C (f (i+1))) w := by
    obtain ⟨r, t, valid, newEq⟩ := fresh (step i)
    obtain ⟨w, hw, hw', _⟩ := fresh_witness (eqv _) (eqv _) (inc (step i)) valid newEq
    exact ⟨w, hw, hw'⟩
  let w (i : Nat) := Classical.choose (pick i)
  have bad := witnesses_bad (fun i => C (f i)) (fun i => add (f i)) (fun i => inc (step i)) w
    (fun i => (Classical.choose_spec (pick i)).1) (fun i => (Classical.choose_spec (pick i)).2)
  obtain ⟨i, j, lt, le⟩ := BranchingComplexity.dickson m w
  exact bad i j lt le

end BranchingComplexity.Progress
