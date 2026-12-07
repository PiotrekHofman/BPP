import BranchingComplexity.Search

/-! Each equation generates two Petri-net transitions. Contexts are the
tokens left in the marking after the transition consumes its left side. -/
namespace BranchingComplexity.Reversible

inductive Fire (E : Eqns m) : Marking m → Marking m → Prop
  | forward {x y} : (x,y) ∈ E → (c : Marking m) → Fire E (add x c) (add y c)
  | reverse {x y} : (x,y) ∈ E → (c : Marking m) → Fire E (add y c) (add x c)

inductive Reach (E : Eqns m) : Marking m → Marking m → Prop
  | refl (x) : Reach E x x
  | tail {x y z} : Reach E x y → Fire E y z → Reach E x z

private theorem assoc (x y z : Marking m) : add (add x y) z = add x (add y z) :=
  funext fun _ => Nat.add_assoc .. 

theorem Fire.symmetric {E : Eqns m} {x y} (h : Fire E x y) : Fire E y x := by
  cases h with
  | forward h c => exact .reverse h c
  | reverse h c => exact .forward h c

theorem Fire.withContext {E : Eqns m} {x y} (h : Fire E x y) (c : Marking m) :
    Fire E (add x c) (add y c) := by
  cases h with
  | forward h s => simpa only [assoc] using (Fire.forward h (add s c))
  | reverse h s => simpa only [assoc] using (Fire.reverse h (add s c))

theorem Reach.trans {E : Eqns m} {x y z} (h : Reach E x y) (h' : Reach E y z) :
    Reach E x z := by
  induction h' with
  | refl => exact h
  | tail _ step ih => exact .tail ih step

theorem Reach.symmetric {E : Eqns m} {x y} (h : Reach E x y) : Reach E y x := by
  induction h with
  | refl => exact .refl _
  | tail _ step ih => exact Reach.trans (Reach.tail (.refl _) step.symmetric) ih

theorem Reach.withContext {E : Eqns m} {x y} (h : Reach E x y) (c : Marking m) :
    Reach E (add x c) (add y c) := by
  induction h with
  | refl => exact .refl _
  | tail _ step ih => exact .tail ih (step.withContext c)

private theorem generators {E : Eqns m} {x y} (h : (x,y) ∈ E) : Reach E x y := by
  let z : Marking m := fun _ => 0
  have act := Fire.forward h z
  exact .tail (.refl _) act

theorem reach_iff_generated {E : Eqns m} {x y} : Reach E x y ↔ Generated E x y := by
  constructor
  · intro h
    induction h with
    | refl => exact .refl _
    | tail _ step ih =>
      apply Generated.trans ih
      cases step with
      | forward base c => exact .context (.equation base) c
      | reverse base c => exact .context (.symm (.equation base)) c
  · exact Generated.least ⟨Reach.refl, Reach.symmetric, Reach.trans⟩
      (fun h c => h.withContext c) (fun _ _ h => generators h)

/-- The input relation for the mutual-reachability compiler of Leroux. -/
theorem mutual_iff_generated {E : Eqns m} {x y} :
    (Reach E x y ∧ Reach E y x) ↔ Generated E x y :=
  ⟨fun h => reach_iff_generated.mp h.1, fun h =>
    let path := reach_iff_generated.mpr h
    ⟨path,path.symmetric⟩⟩

end BranchingComplexity.Reversible
