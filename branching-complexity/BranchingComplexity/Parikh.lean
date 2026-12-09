import BranchingComplexity.Search

/-! A context-free grammar whose terminal Parikh image records the source
and target of silent BPP reachability. Words below retain their full order. -/
namespace BranchingComplexity.Parikh

inductive Sym (m : Nat) where
  | start | root (i : Fin m) | var (i : Fin m) | leaf (i : Fin m)
  deriving DecidableEq

abbrev Word (m : Nat) := List (Sym m)

private def tokens : {m : Nat} → Marking m → List (Fin m)
  | 0, _ => []
  | _+1, p => List.replicate (p 0) 0 ++ (tokens (fun i => p i.succ)).map Fin.succ

private theorem count_map_inj {A B : Type} [DecidableEq A] [DecidableEq B] (f : A → B)
    (inj : ∀ a b, f a = f b → a = b) (xs : List A) (a : A) :
    (xs.map f).count (f a) = xs.count a := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.map_cons, List.count_cons, List.count_cons, ih]
    by_cases h : x = a
    · simp [h]
    · have diff : f x ≠ f a := fun e => h (inj _ _ e)
      simp [beq_iff_eq, h, diff]

private theorem count_tokens {m : Nat} (p : Marking m) (i : Fin m) : (tokens p).count i = p i := by
  induction m with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases (motive := fun i => (tokens p).count i = p i) ?_ ?_ i
    · simp only [tokens, List.count_append, List.count_replicate_self]
      have h : (0 : Fin (n+1)) ∉ (tokens (fun j => p j.succ)).map Fin.succ := by
        intro h
        obtain ⟨j,_,hj⟩ := List.mem_map.mp h
        exact Fin.succ_ne_zero j hj
      rw [List.count_eq_zero_of_not_mem h, Nat.add_zero]
    · intro j
      have ne : (0 : Fin (n+1)) ≠ j.succ := fun h => Fin.succ_ne_zero j h.symm
      simp only [tokens, List.count_append, List.count_replicate, beq_iff_eq, ne, if_false, Nat.zero_add]
      exact (count_map_inj Fin.succ (fun _ _ h => Fin.succ_inj.mp h) _ j).trans (ih _ j)

/-- Ordinary context-free productions. The last production lists the explicitly
ordered right side of an original silent rule. -/
inductive Production (G : Grammar m) : Sym m → Word m → Prop
  | root (i) : Production G .start [.root i, .var i, .start]
  | close : Production G .start []
  | leaf (i) : Production G (.var i) [.leaf i]
  | silent (r : Rule m) : r ∈ G → r.label = none →
      Production G (.var r.src) ((tokens r.rhs).map Sym.var)

inductive Rewrite (G : Grammar m) : Word m → Word m → Prop
  | atPos {s rhs} : Production G s rhs → (l r : Word m) → Rewrite G (l ++ s :: r) (l ++ rhs ++ r)

inductive Derives (G : Grammar m) : Word m → Word m → Prop
  | refl (w) : Derives G w w
  | next {u v w} : Derives G u v → Rewrite G v w → Derives G u w

def roots (w : Word m) : Marking m := fun i => w.count (.root i)
def active (w : Word m) : Marking m := fun i => w.count (.var i)
def leaves (w : Word m) : Marking m := fun i => w.count (.leaf i)
def live (w : Word m) := add (active w) (leaves w)

def Terminal : Sym m → Prop
  | .root _ | .leaf _ => True
  | _ => False

private theorem count_not_map {a : Sym m} (xs : List (Fin m)) (h : ∀ i, Sym.var i ≠ a) :
    (xs.map Sym.var).count a = 0 := by
  apply List.count_eq_zero_of_not_mem
  intro mem
  obtain ⟨i,_,e⟩ := List.mem_map.mp mem
  exact h i e

private theorem count_root_mapped (xs : List (Fin m)) (i : Fin m) :
    (xs.map Sym.var).count (.root i) = 0 := count_not_map xs (fun _ h => by cases h)
private theorem count_leaf_mapped (xs : List (Fin m)) (i : Fin m) :
    (xs.map Sym.var).count (.leaf i) = 0 := count_not_map xs (fun _ h => by cases h)

private theorem active_tokens (p : Marking m) (i : Fin m) :
    ((tokens p).map Sym.var).count (.var i) = p i :=
  (count_map_inj Sym.var (fun _ _ e => Sym.var.inj e) _ i).trans (count_tokens p i)

/-- At every sentential form, the roots already emitted can reach all current
nonterminals plus the tokens already marked as leaves. -/
private theorem sound_step {G : Grammar m} {w w' : Word m} (step : Rewrite G w w')
    (inv : Silent G (roots w) (live w)) : Silent G (roots w') (live w') := by
  rcases step with ⟨prod,l,r⟩
  cases prod with
  | root i =>
    have rootEq : roots (l ++ [.root i,.var i,.start] ++ r) =
        add (roots (l ++ .start :: r)) (unitMark i) := by
      funext j
      simp [roots, add, unitMark, List.count_append, List.count_cons, beq_iff_eq]
      omega
    have liveEq : live (l ++ [.root i,.var i,.start] ++ r) =
        add (live (l ++ .start :: r)) (unitMark i) := by
      funext j
      simp [live,active,leaves,add,unitMark,List.count_append,List.count_cons,beq_iff_eq]
      omega
    rw [rootEq,liveEq]
    exact inv.withContext _
  | close =>
    have hr : roots (l ++ [] ++ r) = roots (l ++ .start :: r) := by
      funext i; simp [roots,List.count_append,List.count_cons,beq_iff_eq]
    have hv : live (l ++ [] ++ r) = live (l ++ .start :: r) := by
      funext i; simp [live,add,active,leaves,List.count_append,List.count_cons,beq_iff_eq]
    exact hr ▸ hv ▸ inv
  | leaf i =>
    have hl : live (l ++ [.leaf i] ++ r) = live (l ++ .var i :: r) := by
      funext j
      simp [live,active,leaves,add,List.count_append,List.count_cons,beq_iff_eq]
      omega
    rw [hl]
    have hr : roots (l ++ [.leaf i] ++ r) = roots (l ++ .var i :: r) := by
      funext j; simp [roots,List.count_append,List.count_cons,beq_iff_eq]
    exact hr ▸ inv
  | silent rule hr ha =>
    let c := add (live l) (live r)
    have oldLive : live (l ++ .var rule.src :: r) = add (unitMark rule.src) c := by
      funext i
      simp [live,c,active,leaves,add,unitMark,List.count_append,List.count_cons,beq_iff_eq]
      omega
    have newLive : live (l ++ (tokens rule.rhs).map Sym.var ++ r) = add rule.rhs c := by
      funext i
      simp only [live,c,active,leaves,add,List.count_append,active_tokens,
        count_leaf_mapped, Nat.add_zero]
      omega
    have newRoot : roots (l ++ (tokens rule.rhs).map Sym.var ++ r) = roots (l ++ .var rule.src :: r) := by
      funext j
      simp [roots,List.count_append,List.count_cons,beq_iff_eq,count_root_mapped]
    rw [newRoot]
    exact .tail inv ⟨rule,hr,ha,c,oldLive,newLive⟩

private theorem Derives.trans {G : Grammar m} {u v w} (h : Derives G u v) (h' : Derives G v w) :
    Derives G u w := by
  induction h' with
  | refl => exact h
  | next _ step ih => exact .next ih step

private theorem Derives.context {G : Grammar m} {u v} (h : Derives G u v) (l r : Word m) :
    Derives G (l ++ u ++ r) (l ++ v ++ r) := by
  induction h with
  | refl => exact .refl _
  | next _ step ih =>
    rcases step with ⟨prod,left,right⟩
    exact .next ih (by simpa [List.append_assoc] using (Rewrite.atPos prod (l++left) (right++r)))

private theorem single {G : Grammar m} {s rhs} (p : Production G s rhs) : Derives G [s] rhs := by
  exact .next (.refl _) (by simpa using Rewrite.atPos p [] [])

private def seed (xs : List (Fin m)) : Word m := xs.flatMap fun i => [.root i, .var i]

private theorem seed_derives (G : Grammar m) (xs : List (Fin m)) : Derives G [.start] (seed xs) := by
  induction xs with
  | nil => exact single .close
  | cons i xs ih =>
    exact (single (.root i)).trans (by simpa [seed] using ih.context [.root i,.var i] [])

private theorem seed_counts (xs : List (Fin m)) (i : Fin m) :
    roots (seed xs) i = xs.count i ∧ active (seed xs) i = xs.count i ∧ leaves (seed xs) i = 0 := by
  induction xs with
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons j xs ih =>
    obtain ⟨hl,ha,hr⟩ := ih
    simp [roots,active,leaves,seed] at hl ha hr
    simp [roots,active,leaves,seed,List.count_cons,beq_iff_eq,hl,ha,hr]

private theorem simulate_step {G : Grammar m} {p q : Marking m} {w : Word m}
    (act : active w = p) (h : Step G p none q) :
    ∃ v, Rewrite G w v ∧ roots v = roots w ∧ leaves v = leaves w ∧ active v = q := by
  rcases h with ⟨rule,hr,ha,c,rfl,rfl⟩
  have pos := congrFun act rule.src
  change w.count (.var rule.src) = _ at pos
  simp [add,unitMark] at pos
  obtain ⟨l,r,rfl⟩ := List.append_of_mem (List.count_pos_iff.mp (by omega : 0 < w.count (.var rule.src)))
  refine ⟨_, .atPos (.silent rule hr ha) l r, ?_, ?_, ?_⟩
  · funext i; simp [roots,List.count_append,List.count_cons,beq_iff_eq,count_root_mapped]
  · funext i; simp [leaves,List.count_append,List.count_cons,beq_iff_eq,count_leaf_mapped]
  · funext i
    have old := congrFun act i
    simp [active,add,unitMark,List.count_append,List.count_cons,beq_iff_eq] at old
    simp [active,add,List.count_append,active_tokens]
    omega

private theorem simulate {G : Grammar m} {p q} (h : Silent G p q) {w : Word m} (act : active w = p) :
    ∃ v, Derives G w v ∧ roots v = roots w ∧ leaves v = leaves w ∧ active v = q := by
  induction h with
  | refl => exact ⟨w,.refl _,rfl,rfl,act⟩
  | tail _ step ih =>
    obtain ⟨u,path,ru,lu,au⟩ := ih
    obtain ⟨v,mv,rv,lv,av⟩ := simulate_step au step
    exact ⟨v,.next path mv,rv.trans ru,lv.trans lu,av⟩

private def freezeSym : Sym m → Word m
  | .start => []
  | .var i | .leaf i => [.leaf i]
  | .root i => [.root i]

private def freeze (w : Word m) : Word m := w.flatMap freezeSym

private theorem freeze_derives (G : Grammar m) (w : Word m) : Derives G w (freeze w) := by
  induction w with
  | nil => exact .refl _
  | cons s w ih =>
    have head : Derives G [s] (freezeSym s) := by
      cases s with
      | start => exact single .close
      | var i => exact single (.leaf i)
      | root | leaf => exact .refl _
    exact (by simpa using head.context [] w : Derives G (s :: w) (freezeSym s ++ w)).trans
      (by simpa [freeze] using ih.context (freezeSym s) [])

private theorem freeze_counts (w : Word m) (i : Fin m) :
    roots (freeze w) i = roots w i ∧ leaves (freeze w) i = live w i := by
  induction w with
  | nil => exact ⟨rfl,rfl⟩
  | cons s w ih =>
    obtain ⟨hx,hy⟩ := ih
    simp [roots,leaves,live,active,add,freeze] at hx hy
    cases s <;>
      simp [roots,leaves,live,active,add,freeze,freezeSym,List.count_cons,beq_iff_eq,hx,hy] <;> omega

private theorem freeze_terminal (w : Word m) : ∀ s ∈ freeze w, Terminal s := by
  intro s hs
  obtain ⟨a,_,mem⟩ := List.mem_flatMap.mp hs
  cases a <;> simp [freezeSym] at mem <;> subst s <;> trivial

/-- Terminal yield of an ordinary CFG, with free variables for both markings. -/
def Image (G : Grammar m) (p q : Marking m) : Prop :=
  ∃ w, Derives G [.start] w ∧ (∀ s ∈ w, Terminal s) ∧ roots w = p ∧ leaves w = q

theorem image_iff_silent (G : Grammar m) (p q : Marking m) : Image G p q ↔ Silent G p q := by
  constructor
  · rintro ⟨w,path,terminal,rfl,rfl⟩
    have inv : Silent G (roots w) (live w) := by
      clear terminal
      induction path with
      | refl =>
        have same : roots ([.start] : Word m) = live [.start] := by
          funext i; simp [roots,live,active,leaves,add,List.count_cons,beq_iff_eq]
        exact same ▸ Silent.refl _
      | next _ step ih => exact sound_step step ih
    have finish : live w = leaves w := by
      funext i
      have z : w.count (.var i) = 0 := List.count_eq_zero.mpr (fun h => terminal (.var i) h)
      simp [live,active,add,z]
    exact finish ▸ inv
  · intro path
    let w := seed (tokens p)
    have rw' : roots w = p := funext fun i => ((seed_counts _ i).1).trans (count_tokens p i)
    have aw : active w = p := funext fun i => ((seed_counts _ i).2.1).trans (count_tokens p i)
    obtain ⟨v,run,rv,lv,av⟩ := simulate path aw
    refine ⟨freeze v, (seed_derives G (tokens p)).trans (run.trans (freeze_derives G v)),
       freeze_terminal v, (funext fun i => (freeze_counts v i).1).trans (rv.trans rw'), ?_⟩
    funext i
    rw [(freeze_counts v i).2]
    have zero := (seed_counts (tokens p) i).2.2
    change leaves w i = 0 at zero
    simp [live,add,av,lv,zero]

end BranchingComplexity.Parikh
