import Std

/-! Quantitative analysis of the search. Counts of residual copies, the size of
a search tree, and the final fast-growing bound are kept separate. -/
namespace BranchingComplexity.Bounds

def Increasing (f : Nat → Nat) := ∀ ⦃x y⦄, x ≤ y → f x ≤ f y
def Inflates (f : Nat → Nat) := ∀ x, x ≤ f x
def DominatesFrom (s : Nat) (f g : Nat → Nat) := ∀ x, s ≤ x → f x ≤ g x

def it (f : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => f (it f n x)

private theorem it_arg {f : Nat → Nat} (hf : Increasing f) (n : Nat) :
    Increasing (it f n) := by
  induction n with
  | zero => intro _ _ h; exact h
  | succ n ih => intro _ _ h; exact hf (ih h)

theorem it_steps {f : Nat → Nat} (hf : Inflates f) {i j : Nat}
    (h : i ≤ j) (x : Nat) : it f i x ≤ it f j x := by
  induction h with
  | refl => exact Nat.le_refl _
  | step h ih => exact Nat.le_trans ih (hf _)

theorem it_infl {f : Nat → Nat} (hf : Inflates f) (n : Nat) :
    Inflates (it f n) := fun x => it_steps hf (Nat.zero_le n) x

private theorem it_head (f : Nat → Nat) (n x : Nat) :
    it f (n+1) x = it f n (f x) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg f ih

private theorem it_add (f : Nat → Nat) (a b x : Nat) :
    it f (a+b) x = it f b (it f a x) := by
  induction b with
  | zero => rfl
  | succ b ih => exact congrArg f ih

private theorem it_chunks (f : Nat → Nat) (k n x : Nat) :
    it (it f k) n x = it f (n*k) x := by
  induction n with
  | zero => simp [it]
  | succ n ih => simp only [it, ih, Nat.succ_mul, it_add]

private theorem it_dom {f g : Nat → Nat} {s : Nat} (hf : Inflates f)
    (hg : Increasing g) (h : DominatesFrom s f g) (n : Nat) :
    DominatesFrom s (it f n) (it g n) := by
  intro x hx
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    exact Nat.le_trans (h _ (Nat.le_trans hx (it_infl hf n x))) (hg ih)

def fast : Nat → (Nat → Nat)
  | 0 => Nat.succ
  | r+1 => fun x => it (fast r) (x+1) x

def ackermann (x : Nat) : Nat := fast x x

theorem fast_infl (r : Nat) : Inflates (fast r) := by
  induction r with
  | zero => exact Nat.le_succ
  | succ r ih => intro x; exact it_infl ih (x+1) x

theorem fast_arg (r : Nat) : Increasing (fast r) := by
  induction r with
  | zero => intro _ _ h; exact Nat.succ_le_succ h
  | succ r ih =>
    intro x y h
    exact Nat.le_trans (it_arg ih (x+1) h)
      (it_steps (fast_infl r) (Nat.succ_le_succ h) y)

theorem fast_index {i j : Nat} (h : i ≤ j) (x : Nat) :
    fast i x ≤ fast j x := by
  induction h with
  | refl => exact Nat.le_refl _
  | @step j h ih =>
    exact Nat.le_trans ih (it_steps (fast_infl j) (i := 1) (j := x+1) (by omega) x)

/-- A block with two lower-level iterations per step fits two extra levels. -/
private theorem two_levels (r x : Nat) (hx : 2 ≤ x) :
    it (it (fast r) 2) (x+2) x ≤ fast (r+2) x := by
  have chunks : DominatesFrom x (it (fast r) (x+1)) (fast (r+1)) := by
    intro y hy
    exact it_steps (fast_infl r) (Nat.succ_le_succ hy) y
  calc
    _ = it (fast r) ((x+2)*2) x := it_chunks ..
    _ ≤ it (fast r) (3*(x+1)) x := it_steps (fast_infl r) (by omega) x
    _ = it (it (fast r) (x+1)) 3 x := (it_chunks ..).symm
    _ ≤ it (fast (r+1)) 3 x :=
      it_dom (it_infl (fast_infl r) (x+1)) (fast_arg _) chunks 3 x (Nat.le_refl _)
    _ ≤ it (fast (r+1)) (x+1) x := it_steps (fast_infl _) (by omega) x

/-- Scalar bound after processing copies of dimension at most k. -/
def blocks (g : Nat → Nat) : Nat → (Nat → Nat)
  | 0 => fun x => it g (x+1) x
  | k+1 => fun x => it (fun y => g (blocks g k y)) (x+2) x

private theorem blocks_infl {g : Nat → Nat} (hg : Inflates g) (k : Nat) :
    Inflates (blocks g k) := by
  induction k with
  | zero => intro x; exact it_infl hg (x+1) x
  | succ k ih =>
    intro x
    exact it_infl (fun y => Nat.le_trans (ih y) (hg _)) (x+2) x

private theorem blocks_mono {g : Nat → Nat} (gm : Increasing g) (gi : Inflates g)
    (k : Nat) : Increasing (blocks g k) := by
  induction k with
  | zero =>
    intro x y h
    exact Nat.le_trans (it_arg gm (x+1) h) (it_steps gi (Nat.succ_le_succ h) y)
  | succ k ih =>
    intro x y h
    let step := fun w => g (blocks g k w)
    have sm : Increasing step := fun ⦃_ _⦄ hxy => gm (ih hxy)
    have si : Inflates step := fun w => Nat.le_trans (blocks_infl gi k w) (gi _)
    exact Nat.le_trans (it_arg sm (x+2) h) (it_steps si (by omega) y)

/-- Every H_k fits at a finite level depending linearly on k. -/
theorem blocks_le_fast {s b : Nat} {g : Nat → Nat} (hs : 2 ≤ s)
    (gi : Inflates g) (gb : DominatesFrom s g (fast b)) (k : Nat) :
    DominatesFrom s (blocks g k) (fast (b+1+2*k)) := by
  induction k with
  | zero =>
    intro x hx
    simpa [blocks, fast] using (it_dom gi (fast_arg b) gb (x+1) x hx)
  | succ k ih =>
    let r := b+1+2*k
    have sb : DominatesFrom s (fun y => g (blocks g k y)) (it (fast r) 2) := by
      intro y hy
      have hy' := Nat.le_trans hy (blocks_infl gi k y)
      have hr : b ≤ r := by dsimp [r]; omega
      exact Nat.le_trans (gb _ hy') (Nat.le_trans (fast_index hr _)
        (fast_arg r (ih y hy)))
    have si : Inflates (fun y => g (blocks g k y)) :=
      fun y => Nat.le_trans (blocks_infl gi k y) (gi _)
    intro x hx
    have h := it_dom si (it_arg (fast_arg r) 2) sb (x+2) x hx
    have heq : r+2 = b+1+2*(k+1) := by dsimp [r]; omega
    exact heq ▸ Nat.le_trans h (two_levels r x (Nat.le_trans hs hx))

/-- A residual configuration counts available copies of each dimension.
The scalar bounds the multiplicity of each dimension. -/
structure Residual where
  size : Nat
  copies : Nat → Nat
  bounded : ∀ j, copies j ≤ size

/-- Selecting a copy of dimension j can create copies only below j. -/
structure Select (g : Nat → Nat) (j : Nat) (a b : Residual) : Prop where
  cost : b.size ≤ g a.size
  consume : b.copies j + 1 ≤ a.copies j
  higher : ∀ i, j < i → b.copies i = a.copies i

inductive Run (g : Nat → Nat) (k : Nat) : Residual → Residual → Prop
  | stop (a) : Run g k a a
  | more {j a b c} : j ≤ k → Select g j a b → Run g k b c → Run g k a c

private theorem untouched {g k a b j} (h : Run g k a b) (hj : k < j) :
    b.copies j = a.copies j := by
  induction h with
  | stop => rfl
  | more hl hs _ ih => exact ih.trans (hs.higher j (Nat.lt_of_le_of_lt hl hj))

private theorem first_top {g k a b} (h : Run g (k+1) a b) :
    Run g k a b ∨ ∃ u v, Run g k a u ∧ Select g (k+1) u v ∧ Run g (k+1) v b := by
  induction h with
  | stop a => exact .inl (.stop a)
  | @more j a u b hl hs tail ih =>
    by_cases hj : j ≤ k
    · rcases ih with low | ⟨mid, after, low, top, rest⟩
      · exact .inl (.more hj hs low)
      · exact .inr ⟨mid, after, .more hj hs low, top, rest⟩
    · have eq : j = k+1 := by omega
      subst j
      exact .inr ⟨a, u, .stop a, hs, tail⟩

private theorem zero_run {g : Nat → Nat} (gm : Increasing g) (gi : Inflates g)
    {a b} (h : Run g 0 a b) : b.size ≤ it g (a.copies 0) a.size := by
  induction h with
  | stop a => exact it_infl gi _ _
  | @more j a u b hl hs tail ih =>
    have eq : j = 0 := by omega
    subst j
    calc
      _ ≤ it g (u.copies 0) u.size := ih
      _ ≤ it g (u.copies 0) (g a.size) := it_arg gm _ hs.cost
      _ = it g (u.copies 0 + 1) a.size := (it_head ..).symm
      _ ≤ it g (a.copies 0) a.size := it_steps gi hs.consume _

private theorem count_top {g : Nat → Nat} (gm : Increasing g) (gi : Inflates g)
    {k : Nat} (lowBound : ∀ {a b}, Run g k a b → b.size ≤ blocks g k a.size)
    (n : Nat) : ∀ {a b}, Run g (k+1) a b → a.copies (k+1) ≤ n →
      b.size ≤ it (fun x => g (blocks g k x)) (n+1) a.size := by
  let f := fun x => g (blocks g k x)
  have fm : Increasing f := fun ⦃_ _⦄ hxy => gm (blocks_mono gm gi k hxy)
  have fi : Inflates f := fun x => Nat.le_trans (blocks_infl gi k x) (gi _)
  have lower {a b} (low : Run g k a b) (n : Nat) : b.size ≤ it f (n+1) a.size :=
    Nat.le_trans (Nat.le_trans (lowBound low) (gi _))
      (it_steps fi (i := 1) (by omega) _)
  induction n with
  | zero =>
    intro a b h cap
    rcases first_top h with low | ⟨u, v, low, top, rest⟩
    · exact lower low 0
    · have old : u.copies (k+1) = a.copies (k+1) := untouched low (Nat.lt_succ_self k)
      have consumed := top.consume
      omega
  | succ n ih =>
    intro a b h cap
    rcases first_top h with low | ⟨u, v, low, top, rest⟩
    · exact lower low (n+1)
    · have old : u.copies (k+1) = a.copies (k+1) := untouched low (Nat.lt_succ_self k)
      have consumed := top.consume
      have cap' : v.copies (k+1) ≤ n := by omega
      have cost : v.size ≤ f a.size := Nat.le_trans top.cost (gm (lowBound low))
      calc
        _ ≤ it f (n+1) v.size := ih rest cap'
        _ ≤ it f (n+1) (f a.size) := it_arg fm _ cost
        _ = it f (n+1+1) a.size := (it_head ..).symm

/-- The arithmetic form of the controlled Dickson length argument. -/
theorem residual_bound {g : Nat → Nat} (gm : Increasing g) (gi : Inflates g)
    {k a b} (h : Run g k a b) : b.size ≤ blocks g k a.size := by
  induction k generalizing a b with
  | zero =>
    exact Nat.le_trans (zero_run gm gi h) (it_steps gi (by have := a.bounded 0; omega) _)
  | succ k ih =>
    have e := count_top gm gi (k := k) (fun run => ih run) (a.copies (k+1)) h (Nat.le_refl _)
    have infl : Inflates (fun x => g (blocks g k x)) :=
      fun x => Nat.le_trans (blocks_infl gi k x) (gi _)
    exact Nat.le_trans e (it_steps infl (by have := a.bounded (k+1); omega) _)

/-- A finite traversal with bounded local work, branching degree and depth.
The time at a node includes the time spent in every child. -/
inductive TreeCost (width work : Nat) : Nat → Nat → Prop
  | leaf {own} : own ≤ work → TreeCost width work 0 own
  | node {depth own : Nat} (times : List Nat) : own ≤ work → times.length ≤ width →
      (∀ t ∈ times, TreeCost width work depth t) →
      TreeCost width work (depth+1) (own + times.sum)

private theorem sum_bound {ts : List Nat} {b : Nat} (each : ∀ t ∈ ts, t ≤ b) :
    ts.sum ≤ ts.length * b := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have head := each t (List.mem_cons_self ..)
    have tail := ih (fun n h => each n (List.mem_cons_of_mem _ h))
    simpa [List.sum_cons, Nat.succ_mul, Nat.add_comm] using Nat.add_le_add head tail

theorem tree_cost_bound {d t width work} (tree : TreeCost width work d t) :
    t ≤ work * (width+1)^d := by
  induction d generalizing t with
  | zero => cases tree with | leaf h => simpa using h
  | succ d ih =>
    cases tree with
    | node ts own len children =>
      let sub := work * (width+1)^d
      have costs : ts.sum ≤ width * sub :=
        Nat.le_trans (sum_bound (fun n hn => ih (children n hn))) (Nat.mul_le_mul_right sub len)
      have root : work ≤ sub := by
        have h : 0 < (width+1)^d := Nat.pow_pos (by omega)
        simpa [sub] using Nat.mul_le_mul_left work h
      calc
        _ ≤ sub + width * sub := Nat.add_le_add (Nat.le_trans own root) costs
        _ = work * (width+1)^(d+1) := by
          rw [Nat.pow_succ, ← Nat.mul_assoc work ((width+1)^d) (width+1)]
          change sub + width * sub = sub * (width + 1)
          rw [Nat.mul_succ, Nat.mul_comm width sub, Nat.add_comm]

def treeEnvelope (g : Nat → Nat) (x : Nat) : Nat := g x * (g x+1)^x

/-- Full deterministic tree cost at a fixed dimension. The two eventual
dominations supply the standard finite-rank majorants of the local
primitive recursive work and its tree envelope. A longest branch carries
a residual run whose final scalar bounds its depth. -/
theorem tree_le_fast {s b k d t : Nat} {g : Nat → Nat} {a last : Residual}
    (hs : 2 ≤ s) (ha : s ≤ a.size) (gm : Increasing g) (gi : Inflates g)
    (gb : DominatesFrom s g (fast b))
    (tb : DominatesFrom s (treeEnvelope g) (fast b))
    (branch : Run g k a last) (depth : d ≤ last.size)
    (tree : TreeCost (g (blocks g k a.size)) (g (blocks g k a.size)) d t) :
    t ≤ fast (b+1+2*k+1) a.size := by
  let m := blocks g k a.size
  let r := b+1+2*k
  have dm : d ≤ m := Nat.le_trans depth (residual_bound gm gi branch)
  have sm : s ≤ m := Nat.le_trans ha (blocks_infl gi k a.size)
  have rm : m ≤ fast r a.size := blocks_le_fast hs gi gb k a.size ha
  have rb : b ≤ r := by dsimp [r]; omega
  calc
    t ≤ g m * (g m+1)^d := tree_cost_bound tree
    _ ≤ treeEnvelope g m := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) dm)
    _ ≤ fast b m := tb _ sm
    _ ≤ fast r m := fast_index rb _
    _ ≤ fast r (fast r a.size) := fast_arg r rm
    _ ≤ fast (r+1) a.size :=
      it_steps (fast_infl r) (i := 2) (j := a.size+1) (by omega) _

/-- The diagonal dominates every run at its input-dependent finite rank. -/
theorem diagonalize {rank x t : Nat} (h : t ≤ fast rank x) :
    t ≤ ackermann (max rank x) :=
  Nat.le_trans h (Nat.le_trans (fast_index (Nat.le_max_left ..) _)
    (fast_arg _ (Nat.le_max_right ..)))

theorem tree_le_ackermann {s b k d t : Nat} {g : Nat → Nat} {a last : Residual}
    (hs : 2 ≤ s) (ha : s ≤ a.size) (gm : Increasing g) (gi : Inflates g)
    (gb : DominatesFrom s g (fast b)) (tb : DominatesFrom s (treeEnvelope g) (fast b))
    (branch : Run g k a last) (depth : d ≤ last.size)
    (tree : TreeCost (g (blocks g k a.size)) (g (blocks g k a.size)) d t) :
    t ≤ ackermann (max (b+1+2*k+1) a.size) :=
  diagonalize (tree_le_fast hs ha gm gi gb tb branch depth tree)

end BranchingComplexity.Bounds
