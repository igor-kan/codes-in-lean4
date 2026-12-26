/-! # continued fraction approximant (order 2005)
Formal Lean 4 verification for `compute_continued_frac_2005` in rational approximation.
-/

/-- Linear recurrence model `x * 2005 + 2005` for continued fraction approximant order 2005. -/
def compute_continued_frac_2005 (x : Nat) : Nat :=
  x * 2005 + 2005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_2005_pos (x : Nat) : compute_continued_frac_2005 x > 0 := by
  dsimp [compute_continued_frac_2005]
  omega

/-- Base value at zero equals `2005`. -/
theorem compute_continued_frac_2005_zero : compute_continued_frac_2005 0 = 2005 := by
  simp [compute_continued_frac_2005]

/-- Constant-step recurrence `compute_continued_frac_2005 (x + 1) = compute_continued_frac_2005 x + 2005`. -/
theorem compute_continued_frac_2005_succ (x : Nat) : compute_continued_frac_2005 (x + 1) = compute_continued_frac_2005 x + 2005 := by
  dsimp [compute_continued_frac_2005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_2005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_2005 x < compute_continued_frac_2005 y := by
  dsimp [compute_continued_frac_2005]
  omega

/-- Injectivity of `compute_continued_frac_2005` on `Nat`. -/
theorem compute_continued_frac_2005_injective {x y : Nat} (h : compute_continued_frac_2005 x = compute_continued_frac_2005 y) : x = y := by
  dsimp [compute_continued_frac_2005] at h
  omega

/-- Factorization `compute_continued_frac_2005 x = 2005 * (x + 1)`. -/
theorem compute_continued_frac_2005_factor (x : Nat) : compute_continued_frac_2005 x = 2005 * (x + 1) := by
  dsimp [compute_continued_frac_2005]
  omega

/-- Divisibility: `2005` divides every value of `compute_continued_frac_2005`. -/
theorem compute_continued_frac_2005_dvd (x : Nat) : 2005 ∣ compute_continued_frac_2005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_2005]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_2005_diff (x k : Nat) : compute_continued_frac_2005 (x + k) - compute_continued_frac_2005 x = k * 2005 := by
  dsimp [compute_continued_frac_2005]
  omega

#guard compute_continued_frac_2005 0 == 2005
#guard compute_continued_frac_2005 1 == 4010
#guard compute_continued_frac_2005 2 == 6015
#eval compute_continued_frac_2005 2
