import BranchingComplexity.Runtime

/-! # Cost of the short-circuiting Boolean search

Each visited node incurs its local charge. Remaining siblings incur no
recursive charge after the first accepting reply. -/
namespace BranchingComplexity.Runtime

private def scan (l : List α) (f : α → Bool × Nat) : Bool × Nat :=
  match l with
  | [] => (false,0)
  | x :: xs =>
    let (found,cost) := f x
    if found then (true,cost) else
      let (more,rest) := scan xs f
      (more,cost + rest)

private theorem scan_map (l : List α) (f : α → β) (g : β → Bool × Nat) :
    scan (l.map f) g = scan l (fun x => g (f x)) := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [List.map_cons,scan,ih]

private theorem scan_attach (l : List α) (f : α → Bool × Nat) :
    scan l.attach (fun x => f x.val) = scan l f := by
  rw [← scan_map, List.attach_map_subtype_val]

private theorem scan_spec (l : List α) (f : α → Bool × Nat) (answer : α → Bool) (bound : α → Nat)
    (correct : ∀ x ∈ l, (f x).1 = answer x ∧ (f x).2 ≤ bound x) :
    (scan l f).1 = l.any answer ∧ (scan l f).2 ≤ (l.map bound).sum := by
  induction l with
  | nil => exact ⟨rfl,Nat.le_refl _⟩
  | cons x xs ih =>
    obtain ⟨head,cost⟩ := correct x (.head _)
    obtain ⟨tail,rest⟩ := ih (fun y hy => correct y (.tail _ hy))
    obtain ⟨b,t,fx⟩ : ∃ b t, f x = (b,t) := ⟨_,_,rfl⟩
    obtain ⟨c,s,sc⟩ : ∃ c s, scan xs f = (c,s) := ⟨_,_,rfl⟩
    cases b <;> simp only [fx,sc,Prod.fst,Prod.snd] at head cost tail rest
    all_goals simp [scan,fx,sc,←head,←tail,List.any_cons]
    all_goals omega

variable {m : Nat} {G : Grammar m} {b : Budget m} (O : SearchOracle G b)

private structure Call (O : SearchOracle G b) where
  node : Eqns m

private instance : WellFoundedRelation (Call O) :=
  { rel := fun n p => O.Child n.node p.node,
    wf := InvImage.wf Call.node O.wellFounded }

private def visitMetered (own : Eqns m → Nat) (call : Call O) : Bool × Nat :=
  match _hk : O.findAttack call.node with
  | none => (true,own call.node)
  | some k =>
    let result := scan (O.enumerate k).attach fun t =>
      visitMetered own ⟨extend call.node k t.val⟩
    (result.1,own call.node + result.2)
termination_by call
decreasing_by exact ⟨k, _, _hk, t.property, rfl⟩

/-- Executable depth-first search returning the decision and the sum of
local charges for exactly the nodes it visited. -/
def metered (own : Eqns m → Nat) (E : Eqns m) : Bool × Nat := visitMetered O own ⟨E⟩

private theorem metered_eq (own : Eqns m → Nat) (E : Eqns m) :
    metered O own E =
      match O.findAttack E with
      | none => (true,own E)
      | some k =>
        let result := scan (O.enumerate k) (fun t => metered O own (extend E k t))
        (result.1,own E + result.2) := by
  unfold metered
  rw [visitMetered]
  cases hk : O.findAttack E with
  | none => simp [hk]
  | some k =>
    simp only [hk]
    rw [scan_attach (O.enumerate k) (fun t => visitMetered O own ⟨extend E k t⟩)]

theorem metered_spec (own : Eqns m → Nat) (E : Eqns m) :
    (metered O own E).1 = O.decide E ∧ (metered O own E).2 ≤ total O own E := by
  induction E using O.wellFounded.induction with
  | h E ih =>
    rw [metered_eq,O.decide_eq,total_eq]
    cases hk : O.findAttack E with
    | none => simp [children,hk]
    | some k =>
      let child := extend E k
      obtain ⟨ok,cost⟩ := scan_spec (O.enumerate k) (fun t => metered O own (child t))
        (fun t => O.decide (child t)) (fun t => total O own (child t))
        (fun t ht => ih _ ⟨k,t,hk,ht,rfl⟩)
      simp only [children,hk,List.map_map]
      exact ⟨ok,Nat.add_le_add_left cost _⟩

end BranchingComplexity.Runtime
