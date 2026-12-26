/-! # continued fraction approximant (order 9005)
Formal Lean 4 verification for `compute_continued_frac_9005` in rational approximation.
-/

/-- Linear recurrence model `x * 9005 + 9005` for continued fraction approximant order 9005. -/
def compute_continued_frac_9005 (x : Nat) : Nat :=
  x * 9005 + 9005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_9005_pos (x : Nat) : compute_continued_frac_9005 x > 0 := by
  dsimp [compute_continued_frac_9005]
  omega

/-- Base value at zero equals `9005`. -/
theorem compute_continued_frac_9005_zero : compute_continued_frac_9005 0 = 9005 := by
  simp [compute_continued_frac_9005]

/-- Constant-step recurrence `compute_continued_frac_9005 (x + 1) = compute_continued_frac_9005 x + 9005`. -/
theorem compute_continued_frac_9005_succ (x : Nat) : compute_continued_frac_9005 (x + 1) = compute_continued_frac_9005 x + 9005 := by
  dsimp [compute_continued_frac_9005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_9005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_9005 x < compute_continued_frac_9005 y := by
  dsimp [compute_continued_frac_9005]
  omega

/-- Injectivity of `compute_continued_frac_9005` on `Nat`. -/
theorem compute_continued_frac_9005_injective {x y : Nat} (h : compute_continued_frac_9005 x = compute_continued_frac_9005 y) : x = y := by
  dsimp [compute_continued_frac_9005] at h
  omega

/-- Factorization `compute_continued_frac_9005 x = 9005 * (x + 1)`. -/
theorem compute_continued_frac_9005_factor (x : Nat) : compute_continued_frac_9005 x = 9005 * (x + 1) := by
  dsimp [compute_continued_frac_9005]
  omega

/-- Divisibility: `9005` divides every value of `compute_continued_frac_9005`. -/
theorem compute_continued_frac_9005_dvd (x : Nat) : 9005 ∣ compute_continued_frac_9005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_9005]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_9005_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_9005 x ≤ compute_continued_frac_9005 y := by
  dsimp [compute_continued_frac_9005]
  omega

#guard compute_continued_frac_9005 0 == 9005
#guard compute_continued_frac_9005 1 == 18010
#guard compute_continued_frac_9005 2 == 27015
#eval compute_continued_frac_9005 2
