import BranchingComplexity.Search
import BranchingComplexity.Progress
import BranchingComplexity.Bounds

/-! A cell fixes all but a list of coordinates. At each search edge the cells
cover all still-minimal vectors. Splitting the cell that contains the fresh
witness produces an actual residual run for the quantitative Dickson bound. -/
namespace BranchingComplexity.Geometry

open Bounds
abbrev V (m : Nat) := Marking m

structure Cell (m : Nat) where
  free : List (Fin m)
  fixed : V m

def Contains (c : Cell m) (x : V m) := ∀ j, j ∉ c.free → x j = c.fixed j

private def slice (c : Cell m) (j : Fin m) (t : Nat) : Cell m :=
  ⟨c.free.erase j, fun k => if k = j then t else c.fixed k⟩

private def split (c : Cell m) (w : V m) : List (Cell m) :=
  c.free.flatMap fun j => (List.range (w j)).map (slice c j)

private theorem split_cover {c : Cell m} {w x : V m}
    (hw : Contains c w) (hx : Contains c x) (bad : ¬ Progress.Below w x) :
    ∃ c' ∈ split c w, Contains c' x := by
  obtain ⟨j,hj⟩ := Classical.not_forall.mp bad
  have lt : x j < w j := Nat.lt_of_not_ge hj
  have mem : j ∈ c.free := by
    apply Classical.byContradiction
    intro outside
    have := (hw j outside).trans (hx j outside).symm
    omega
  refine ⟨slice c j (x j), List.mem_flatMap.mpr ⟨j,mem,
    List.mem_map.mpr ⟨_,List.mem_range.mpr lt,rfl⟩⟩, ?_⟩
  intro k hk
  by_cases eq : k = j
  · simp [slice,eq]
  · have old : k ∉ c.free := fun h => hk ((List.mem_erase_of_ne eq).mpr h)
    simpa [slice,eq] using hx k old

private theorem split_dim {c d : Cell m} {w} (hd : d ∈ split c w) :
    d.free.length < c.free.length := by
  obtain ⟨j,hj,mem⟩ := List.mem_flatMap.mp hd
  obtain ⟨t,_,rfl⟩ := List.mem_map.mp mem
  change (c.free.erase j).length < c.free.length
  rw [List.length_erase_of_mem hj]
  have := List.length_pos_of_mem hj
  omega

private theorem split_size (c : Cell m) (w : V m) (b : Nat) (hw : ∀ j, w j ≤ b) :
    (split c w).length ≤ c.free.length * b := by
  unfold split
  generalize c.free = xs
  induction xs with
  | nil => simp
  | cons j xs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_map, List.length_range,
      List.length_cons, Nat.succ_mul]
    have := hw j
    omega

private def residual (cs : List (Cell m)) (z : Nat) (hz : cs.length ≤ z) : Residual :=
  ⟨z, fun k => cs.countP (fun c => c.free.length == k),
   fun _ => Nat.le_trans List.countP_le_length hz⟩

/-- Only the bounds for work at a single node are parameters. One scalar
controls the encoding of a child and the numeric values in its equations. -/
structure Local {m : Nat} {G : Grammar m} {b : Budget m} (O : SearchOracle G b) (measure : Eqns m → Nat) (small : Nat → Nat) : Prop where
  childData : ∀ {E E' : Eqns m} {z}, O.Child E' E → measure E ≤ z → measure E' ≤ small z
  equationSize : ∀ {E E' : Eqns m} {z}, O.Child E' E → measure E ≤ z →
    ∀ r s, (r,s) ∈ E' → max (Progress.size r) (Progress.size s) ≤ small z

structure Frame (measure : Eqns m → Nat) (E : Eqns m) where
  cells : List (Cell m)
  z : Nat
  dataBound : measure E ≤ z
  countBound : cells.length ≤ z
  dimBound : m ≤ z
  dims : ∀ c ∈ cells, c.free.length ≤ m
  cover : ∀ x, ¬ Progress.Nonminimal (Generated E) x → ∃ c ∈ cells, Contains c x

def Frame.state {m : Nat} {measure : Eqns m → Nat} {E : Eqns m} (f : Frame measure E) := residual f.cells f.z f.countBound

def start (measure : Eqns m → Nat) (E : Eqns m) (z : Nat) (hd : measure E ≤ z)
    (hm : m ≤ z) (hp : 1 ≤ z) : Frame measure E where
  cells := [⟨List.finRange m, fun _ => 0⟩]
  z := z
  dataBound := hd
  countBound := hp
  dimBound := hm
  dims := by simp
  cover := by
    intro x _
    refine ⟨_, List.mem_singleton_self _, ?_⟩
    intro j h
    exact False.elim (h (List.mem_ofFn.mpr ⟨j,rfl⟩))

variable {m : Nat} {G : Grammar m} {b : Budget m} {O : SearchOracle G b}
variable {measure : Eqns m → Nat} {small g : Nat → Nat}

def Room (small g : Nat → Nat) := ∀ z, z + 1 + z * small z + small z ≤ g z

theorem advance (control : Local O measure small) (room : Room small g)
    {E E'} (edge : O.Child E' E) (f : Frame measure E) :
    ∃ f' : Frame measure E', f'.z = g f.z ∧
      ∃ j ≤ m, Select g j f.state f'.state := by
  classical
  obtain ⟨r,s,hin,hn⟩ := SearchOracle.Child.freshEquation O edge
  have inc := SearchOracle.Child.extends O edge
  obtain ⟨w,old,new,bound⟩ := Progress.fresh_witness (Generated.equivalence E)
    (Generated.equivalence E') inc (Generated.equation hin) hn
  have cap := Nat.le_trans bound (control.equationSize edge f.dataBound r s hin)
  obtain ⟨c,mem,hw⟩ := f.cover w old
  obtain ⟨l,rgt,parts⟩ := List.mem_iff_append.mp mem
  let pieces := split c w
  let cs := l ++ pieces ++ rgt
  have dim := f.dims c mem
  have oldlen := f.countBound
  rw [parts] at oldlen
  simp only [List.length_append,List.length_cons] at oldlen
  have plen := split_size c w (small f.z) (fun j => Nat.le_trans (Progress.coord_le_size w j) cap)
  have pl : pieces.length ≤ f.z * small f.z :=
    Nat.le_trans plen (Nat.mul_le_mul_right _ (Nat.le_trans dim f.dimBound))
  have room' := room f.z
  have len : cs.length ≤ g f.z := by simp only [cs,List.length_append]; omega
  have dims : ∀ d ∈ cs, d.free.length ≤ m := by
    intro d hd
    simp only [cs, List.mem_append] at hd
    rcases hd with (left | mid) | right
    · exact f.dims _ (parts ▸ List.mem_append_left _ left)
    · exact Nat.le_trans (Nat.le_of_lt (split_dim mid)) dim
    · exact f.dims _ (parts ▸ List.mem_append_right _ (List.mem_cons_of_mem _ right))
  have cover : ∀ x, ¬ Progress.Nonminimal (Generated E') x → ∃ d ∈ cs, Contains d x := by
    intro x normal
    obtain ⟨d,hd,hx⟩ := f.cover x (fun lost => normal (Progress.nonminimal_mono inc lost))
    rw [parts] at hd
    rcases List.mem_append.mp hd with left | right
    · exact ⟨d,by simp [cs,left],hx⟩
    · rcases List.mem_cons.mp right with eq | right
      · subst d
        have bad : ¬ Progress.Below w x := fun le => normal (Progress.nonminimal_upward (C := Generated E')
          (fun _ _ ctx h => Generated.context h ctx) new le)
        obtain ⟨d,hd,hcx⟩ := split_cover hw hx bad
        exact ⟨d,by simp [cs,show d ∈ pieces from hd],hcx⟩
      · exact ⟨d,by simp [cs,right],hx⟩
  let f' : Frame measure E' := ⟨cs,g f.z, Nat.le_trans (control.childData edge f.dataBound)
    (by omega),len,Nat.le_trans f.dimBound (by omega),dims,cover⟩
  refine ⟨f',rfl,c.free.length,dim,⟨Nat.le_refl _, ?_, ?_⟩⟩
  · change cs.countP _ + 1 ≤ f.cells.countP _
    have empty : pieces.countP (fun d => d.free.length == c.free.length) = 0 := by
      apply List.countP_eq_zero.mpr
      intro d hd
      exact fun he => (Nat.ne_of_lt (split_dim hd)) (beq_iff_eq.mp he)
    simp [cs,parts,List.countP_append,List.countP_cons,empty]
    omega
  · intro j hj
    change cs.countP _ = f.cells.countP _
    have empty : pieces.countP (fun d => d.free.length == j) = 0 := by
      apply List.countP_eq_zero.mpr
      intro d hd
      exact fun he => (Nat.ne_of_lt (Nat.lt_trans (split_dim hd) hj)) (beq_iff_eq.mp he)
    simp [cs,parts,List.countP_append,List.countP_cons,empty,Nat.ne_of_lt hj]

/-- A path counts actual successive recursive calls, in root-to-leaf order. -/
inductive Path (O : SearchOracle G b) : Eqns m → Eqns m → Nat → Prop
  | nil (E) : Path O E E 0
  | cons {E E' last n} : O.Child E' E → Path O E' last n → Path O E last (n+1)

theorem path_run (control : Local O measure small) (room : Room small g)
    {E last n} (p : Path O E last n) (f : Frame measure E) :
    ∃ final : Frame measure last, Run g m f.state final.state ∧ f.z + n ≤ final.z := by
  induction p with
  | nil => exact ⟨f,.stop _,by omega⟩
  | cons e _ ih =>
    obtain ⟨f',hz,j,hj,sel⟩ := advance control room e f
    obtain ⟨last,h,hn⟩ := ih f'
    have hz' := room f.z
    exact ⟨last,.more hj sel h,by omega⟩

theorem path_bounds (control : Local O measure small) (room : Room small g)
    (gm : Increasing g) (gi : Inflates g) {E last n} (p : Path O E last n)
    (f : Frame measure E) :
    n ≤ blocks g m f.z ∧ measure last ≤ blocks g m f.z := by
  obtain ⟨final,run,dep⟩ := path_run control room p f
  have bound : final.z ≤ blocks g m f.z := residual_bound gm gi run
  exact ⟨by omega,Nat.le_trans final.dataBound bound⟩

end BranchingComplexity.Geometry
