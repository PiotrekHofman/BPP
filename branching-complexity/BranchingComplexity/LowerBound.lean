import BranchingComplexity.Search

/-! The semantic reduction for the lower bound. Original edge labels are shifted
by one, so visible label zero can lead every singleton to the empty marking. -/
namespace BranchingComplexity.LowerBound

structure Edge (m : Nat) where
  src : Fin m
  act : Nat
  dst : Fin m

abbrev Graph (m : Nat) := List (Edge m)

def HasEdge (es : Graph m) (s : Fin m) (a : Nat) (t : Fin m) : Prop :=
  Edge.mk s a t ∈ es

structure StrongBisimulation (es : Graph m) (R : Fin m → Fin m → Prop) : Prop where
  symm : ∀ {s t}, R s t → R t s
  step : ∀ {s t a s'}, R s t → HasEdge es s a s' → ∃ t', HasEdge es t a t' ∧ R s' t'

def StronglyBisimilar (es : Graph m) (s t : Fin m) : Prop :=
  ∃ R, StrongBisimulation es R ∧ R s t

def emptyMark : Marking m := fun _ => 0
private def keep (e : Edge m) : Rule m := ⟨e.src, some (e.act+1), unitMark e.dst⟩
private def stop (s : Fin m) : Rule m := ⟨s, some 0, emptyMark⟩

def encode (es : Graph m) : Grammar m :=
  es.map keep ++ (List.finRange m).map stop

private theorem add_empty (p : Marking m) : add p emptyMark = p := by
  funext i
  exact Nat.add_zero _

private theorem singleton_split {s t : Fin m} {c : Marking m}
    (h : unitMark s = add (unitMark t) c) : t = s ∧ c = emptyMark := by
  have eq : s = t := by
    by_cases eq : s = t
    · exact eq
    · have h' := congrFun h t
      simp [add,unitMark,eq] at h'
      omega
  subst s
  refine ⟨rfl, ?_⟩
  funext i
  have h' := congrFun h i
  change unitMark t i = unitMark t i + c i at h'
  change c i = 0
  omega

private theorem no_empty_step {G : Grammar m} {a : Label} {q : Marking m} :
    ¬ Step G emptyMark a q := by
  rintro ⟨r, _, _, c, hp, _⟩
  have h := congrFun hp r.src
  simp [emptyMark, add, unitMark] at h
  omega

private theorem no_tau {es : Graph m} {p q : Marking m} : ¬ Step (encode es) p none q := by
  rintro ⟨r, hr, hl, _⟩
  rcases List.mem_append.mp hr with h | h
  · obtain ⟨e, _, rfl⟩ := List.mem_map.mp h
    contradiction
  · obtain ⟨s, _, rfl⟩ := List.mem_map.mp h
    contradiction

private theorem silent_eq {es : Graph m} {p q : Marking m} (h : Silent (encode es) p q) : p = q := by
  cases h with
  | refl => rfl
  | tail _ step => exact (no_tau step).elim

private theorem mem_vertices (s : Fin m) : s ∈ List.finRange m := by
  induction m with
  | zero => exact Fin.elim0 s
  | succ n ih =>
    rw [List.finRange_succ]
    refine Fin.cases (motive := fun i => i ∈ 0 :: List.map Fin.succ (List.finRange n)) ?_ ?_ s
    · exact List.Mem.head _
    · exact fun i => List.mem_cons_of_mem _ (List.mem_map.mpr ⟨i, ih i, rfl⟩)

private theorem singleton_step {es : Graph m} {s : Fin m} {a : Label} {q : Marking m} :
    Step (encode es) (unitMark s) a q ↔
      (∃ l t, HasEdge es s l t ∧ a = some (l+1) ∧ q = unitMark t) ∨
      (a = some 0 ∧ q = emptyMark) := by
  constructor
  · rintro ⟨r,hr,hl,c,hp,hq⟩
    obtain ⟨hs,rfl⟩ := singleton_split hp
    rw [add_empty] at hq
    rcases List.mem_append.mp hr with h | h
    · obtain ⟨⟨src,l,t⟩,he,rfl⟩ := List.mem_map.mp h
      change src = s at hs
      subst src
      exact Or.inl ⟨l,t,he,hl.symm,hq⟩
    · obtain ⟨t,_,rfl⟩ := List.mem_map.mp h
      exact Or.inr ⟨hl.symm,hq⟩
  · rintro (⟨l,t,h,rfl,rfl⟩ | ⟨rfl,rfl⟩)
    · refine ⟨keep ⟨s,l,t⟩, List.mem_append_left _ (List.mem_map.mpr ⟨_,h,rfl⟩),rfl,
        emptyMark,(add_empty _).symm,(add_empty _).symm⟩
    · refine ⟨stop s, List.mem_append_right _ (List.mem_map.mpr ⟨s,?_,rfl⟩), rfl,
        emptyMark,(add_empty _).symm,(add_empty _).symm⟩
      exact mem_vertices s

/-- All types terminate in one visible action; zero visible actions cannot
terminate a singleton in this grammar. -/
theorem singleton_norm_one (es : Graph m) (s : Fin m) :
    Step (encode es) (unitMark s) (some 0) emptyMark ∧
    ¬ Silent (encode es) (unitMark s) emptyMark := by
  refine ⟨singleton_step.mpr (Or.inr ⟨rfl,rfl⟩), ?_⟩
  intro path
  have h := congrFun (silent_eq path) s
  simp [unitMark,emptyMark] at h

theorem encode_normed (es : Graph m) : Normed (encode es) :=
  fun i => .tail (.refl _) (singleton_norm_one es i).1

private def Lift (R : Fin m → Fin m → Prop) (p q : Marking m) : Prop :=
  (p = emptyMark ∧ q = emptyMark) ∨ ∃ s t, p = unitMark s ∧ q = unitMark t ∧ R s t

private theorem forward {es : Graph m} {R : Fin m → Fin m → Prop} (h : StrongBisimulation es R) :
    BranchingBisimulation (encode es) (Lift R) := by
  constructor
  · rintro p q (⟨hp,hq⟩ | ⟨s,t,hp,hq,rel⟩)
    · exact Or.inl ⟨hq,hp⟩
    · exact Or.inr ⟨t,s,hq,hp,h.symm rel⟩
  · rintro p q a p' (⟨rfl,rfl⟩ | ⟨s,t,rfl,rfl,rel⟩) move
    · exact (no_empty_step move).elim
    · have same : Lift R (unitMark s) (unitMark t) := Or.inr ⟨_,_,rfl,rfl,rel⟩
      rcases singleton_step.mp move with ⟨l,s',hs,rfl,rfl⟩ | ⟨rfl,rfl⟩
      · obtain ⟨t',ht,rel'⟩ := h.step rel hs
        exact ⟨unitMark t, unitMark t', ⟨.refl _, Or.inl (singleton_step.mpr (Or.inl ⟨_,_,ht,rfl,rfl⟩))⟩,
          same, Or.inr ⟨_,_,rfl,rfl,rel'⟩⟩
      · exact ⟨unitMark t, emptyMark, ⟨.refl _, Or.inl (singleton_norm_one es t).1⟩,
          same, Or.inl ⟨rfl,rfl⟩⟩

private theorem backward {es : Graph m} {R : Marking m → Marking m → Prop}
    (h : BranchingBisimulation (encode es) R) :
    StrongBisimulation es (fun s t => R (unitMark s) (unitMark t)) := by
  constructor
  · exact h.symm
  · intro s t a s' rel edge
    have move := singleton_step.mpr (Or.inl ⟨a,s',edge,rfl,rfl⟩)
    obtain ⟨u,v,⟨silent,last⟩,_,rel'⟩ := h.matchStep rel move
    obtain rfl := silent_eq silent
    rcases last with last | ⟨contra,_⟩
    · rcases singleton_step.mp last with ⟨l,t',ht,eq,rfl⟩ | ⟨contra,_⟩
      · have al : a = l := Nat.succ.inj (Option.some.inj eq)
        exact ⟨t',al ▸ ht,rel'⟩
      · exact (Nat.noConfusion (Option.some.inj contra))
    · contradiction

/-- The transformation preserves and reflects the answer on input states. -/
theorem reduction_correct (es : Graph m) (s t : Fin m) :
    StronglyBisimilar es s t ↔ Bisimilar (encode es) (unitMark s) (unitMark t) := by
  constructor
  · rintro ⟨R,h,rel⟩
    exact ⟨Lift R, forward h, Or.inr ⟨s,t,rfl,rfl,rel⟩⟩
  · rintro ⟨R,h,rel⟩
    exact ⟨_,backward h, rel⟩

end BranchingComplexity.LowerBound
