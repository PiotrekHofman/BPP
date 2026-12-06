import BranchingComplexity.Geometry

/-! Accounting for the entire OR tree of actual search calls. A node's local
charge includes constructing its children, so costs of early stopping are
bounded by visiting the complete list. -/
namespace BranchingComplexity.Runtime

open Geometry Bounds
variable {m : Nat} {G : Grammar m} {b : Budget m} (O : SearchOracle G b)

def children (E : Eqns m) : List (Eqns m) :=
  match O.findAttack E with
  | none => []
  | some k => (O.enumerate k).map (extend E k)

theorem mem_children {E E' : Eqns m} : E' ∈ children O E ↔ O.Child E' E := by
  constructor
  · intro hm
    cases hk : O.findAttack E with
    | none => simp [children,hk] at hm
    | some k =>
      obtain ⟨t,ht,rfl⟩ := List.mem_map.mp (show E' ∈ (O.enumerate k).map _ by
        simpa [children,hk] using hm)
      exact ⟨k,t,hk,ht,rfl⟩
  · rintro ⟨k,t,hk,ht,rfl⟩
    exact (by simpa [children,hk] using
      (List.mem_map.mpr ⟨t,ht,rfl⟩ : extend E k t ∈ (O.enumerate k).map (extend E k)))

noncomputable def total (own : Eqns m → Nat) : Eqns m → Nat :=
  O.wellFounded.fix fun E rec =>
    own E + ((children O E).attach.map fun t => rec t.val ((mem_children O).mp t.property)).sum

theorem total_eq (own : Eqns m → Nat) (E : Eqns m) :
    total O own E = own E + ((children O E).map (total O own)).sum := by
  unfold total
  rw [WellFounded.fix_eq]
  rw [List.attach_map_val]

private theorem snoc {E v w n} (p : Path O E v n) (h : O.Child w v) : Path O E w (n+1) := by
  induction p with
  | nil => exact .cons h (.nil _)
  | cons edge _ ih => exact .cons edge (ih h)

private theorem largest {P : Nat → Prop} (root : P 0) (k : Nat) (cap : ∀ i, P i → i ≤ k) :
    ∃ d, P d ∧ ∀ i, P i → i ≤ d := by
  induction k with
  | zero => exact ⟨0,root,cap⟩
  | succ k ih =>
    by_cases h : P (k+1)
    · exact ⟨_,h,cap⟩
    · apply ih
      intro i hi
      have := cap i hi
      have ne : i ≠ k+1 := fun e => h (e ▸ hi)
      omega

/-- An operation count for the actual children (including repeated answers).
Local charges and branching are the only cost quantities supplied here. -/
theorem full_tree {E : Eqns m} {depth width work} {own : Eqns m → Nat}
    (cap : ∀ {i v}, Path O E v i → i ≤ depth)
    (wide : ∀ {i v}, Path O E v i → (children O v).length ≤ width)
    (charge : ∀ {i v}, Path O E v i → own v ≤ work) :
    TreeCost width work depth (total O own E) := by
  have aux (n : Nat) : ∀ {i v}, Path O E v i → i+n = depth →
      TreeCost width work n (total O own v) := by
    induction n with
    | zero =>
      intro i v p eq
      have empty : children O v = [] := by
        cases hk : children O v with
        | nil => rfl
        | cons h t =>
          have he : O.Child h v := (mem_children O).mp (by simp [hk])
          have := cap (snoc O p he)
          omega
      rw [total_eq, empty, List.map_nil,List.sum_nil,Nat.add_zero]
      exact .leaf (charge p)
    | succ n ih =>
      intro i v p eq
      rw [total_eq]
      apply TreeCost.node _ (charge p) (by simpa using wide p)
      intro t ht
      obtain ⟨child,mem,rfl⟩ := List.mem_map.mp ht
      exact ih (snoc O p ((mem_children O).mp mem)) (by omega)
  exact aux depth (.nil E) (Nat.zero_add _)

theorem full_tree_fast {own measure : Eqns m → Nat} {g small : Nat → Nat}
    (localBounds : Local O measure small) (room : Room small g)
    (gm : Increasing g) (gi : Inflates g)
    (charges : ∀ E z, measure E ≤ z → own E ≤ g z ∧ (children O E).length ≤ g z)
    {bidx} (gb : DominatesFrom 2 g (fast bidx))
    (tb : DominatesFrom 2 (treeEnvelope g) (fast bidx))
    {E : Eqns m} (f : Frame measure E) (input : 2 ≤ f.z) :
    total O own E ≤ fast (bidx+1+2*m+1) f.z := by
  let M := blocks g m f.z
  have bounds {n v} (p : Path O E v n) : n ≤ M ∧ measure v ≤ M :=
    path_bounds localBounds room gm gi p f
  obtain ⟨d,⟨v,p⟩,deep⟩ := largest (P := fun i => ∃ v, Path O E v i)
    ⟨E,.nil E⟩ M (fun _ ⟨_,p⟩ => (bounds p).1)
  have tree : TreeCost (g M) (g M) d (total O own E) :=
    full_tree O (fun h => deep _ ⟨_,h⟩)
      (fun h => (charges _ M (bounds h).2).2) (fun h => (charges _ M (bounds h).2).1)
  obtain ⟨last,run,dep⟩ := path_run localBounds room p f
  exact tree_le_fast (s := 2) (a := f.state) (last := last.state) (by decide)
    input gm gi gb tb run (show d ≤ last.z by omega) tree

end BranchingComplexity.Runtime
