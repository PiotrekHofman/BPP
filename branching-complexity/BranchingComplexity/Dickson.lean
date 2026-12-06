import Std

namespace BranchingComplexity

/-- Each suffix of a sequence of naturals attains its minimum. -/
private theorem suffixMin (a : Nat → Nat) (k : Nat) :
    ∃ i, k ≤ i ∧ ∀ j, k ≤ j → a i ≤ a j := by
  classical
  have lower (v : Nat) : ∀ i, k ≤ i → a i = v →
      ∃ s, k ≤ s ∧ ∀ j, k ≤ j → a s ≤ a j := by
    induction v using Nat.strongRecOn with
    | ind v ih =>
      intro i hi hv
      by_cases h : ∃ j, k ≤ j ∧ a j < v
      · obtain ⟨j, hj, hjv⟩ := h
        exact ih (a j) hjv j hj rfl
      · refine ⟨i, hi, ?_⟩
        intro j hj
        rw [hv]
        exact Nat.le_of_not_gt (fun hlt => h ⟨j, hj, hlt⟩)
  exact lower (a k) k (Nat.le_refl _) rfl

private theorem monoSteps {a : Nat → Nat} (h : ∀ i, a i ≤ a (i+1)) :
    ∀ {i j}, i ≤ j → a i ≤ a j := by
  intro i j hij
  induction hij with
  | refl => exact Nat.le_refl _
  | step hle ih => exact Nat.le_trans ih (h _)

private theorem monotoneSubseq (a : Nat → Nat) :
    ∃ b : Nat → Nat, ∀ i j, i < j → b i < b j ∧ a (b i) ≤ a (b j) := by
  classical
  let pick (k : Nat) := Classical.choose (suffixMin a k)
  have spec (k : Nat) := Classical.choose_spec (suffixMin a k)
  let b : Nat → Nat := Nat.rec (pick 0) (fun _ prev => pick (prev+1))
  have unfoldNext (i : Nat) : b (i+1) = pick (b i+1) := rfl
  have inc (i : Nat) : b i < b (i+1) := by
    rw [unfoldNext]
    exact (spec _).1
  have amin (i : Nat) : a (b i) ≤ a (b (i+1)) := by
    cases i with
    | zero => exact (spec 0).2 _ (Nat.zero_le _)
    | succ i =>
      exact (spec (b i+1)).2 _ (Nat.le_trans (inc i) (Nat.le_of_lt (inc (i+1))))
  refine ⟨b, fun i j hij => ?_⟩
  exact ⟨Nat.lt_of_lt_of_le (inc i) (monoSteps (fun t => Nat.le_of_lt (inc t)) hij),
    monoSteps amin (Nat.le_of_lt hij)⟩

/-- Every infinite sequence in ℕᵐ has an increasing pair, in coordinatewise order. -/
theorem dickson (m : Nat) (x : Nat → Fin m → Nat) :
    ∃ i j, i < j ∧ ∀ k, x i k ≤ x j k := by
  induction m with
  | zero => exact ⟨0, 1, by decide, fun k => Fin.elim0 k⟩
  | succ m ih =>
    obtain ⟨b, hb⟩ := monotoneSubseq (fun i => x i (Fin.last m))
    obtain ⟨i, j, hij, hp⟩ := ih (fun i k => x (b i) k.castSucc)
    exact ⟨b i, b j, (hb i j hij).1, Fin.lastCases (hb i j hij).2 hp⟩

end BranchingComplexity
