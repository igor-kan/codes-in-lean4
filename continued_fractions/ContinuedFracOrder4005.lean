/-! # continued fraction approximant (order 4005)
Formal Lean 4 verification for `compute_continued_frac_4005` in rational approximation.
-/

/-- Linear recurrence model `x * 4005 + 4005` for continued fraction approximant order 4005. -/
def compute_continued_frac_4005 (x : Nat) : Nat :=
  x * 4005 + 4005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_4005_pos (x : Nat) : compute_continued_frac_4005 x > 0 := by
  dsimp [compute_continued_frac_4005]
  omega

/-- Base value at zero equals `4005`. -/
theorem compute_continued_frac_4005_zero : compute_continued_frac_4005 0 = 4005 := by
  simp [compute_continued_frac_4005]

/-- Constant-step recurrence `compute_continued_frac_4005 (x + 1) = compute_continued_frac_4005 x + 4005`. -/
theorem compute_continued_frac_4005_succ (x : Nat) : compute_continued_frac_4005 (x + 1) = compute_continued_frac_4005 x + 4005 := by
  dsimp [compute_continued_frac_4005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_4005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_4005 x < compute_continued_frac_4005 y := by
  dsimp [compute_continued_frac_4005]
  omega

/-- Injectivity of `compute_continued_frac_4005` on `Nat`. -/
theorem compute_continued_frac_4005_injective {x y : Nat} (h : compute_continued_frac_4005 x = compute_continued_frac_4005 y) : x = y := by
  dsimp [compute_continued_frac_4005] at h
  omega

/-- Factorization `compute_continued_frac_4005 x = 4005 * (x + 1)`. -/
theorem compute_continued_frac_4005_factor (x : Nat) : compute_continued_frac_4005 x = 4005 * (x + 1) := by
  dsimp [compute_continued_frac_4005]
  omega

/-- Divisibility: `4005` divides every value of `compute_continued_frac_4005`. -/
theorem compute_continued_frac_4005_dvd (x : Nat) : 4005 ∣ compute_continued_frac_4005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_4005]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_4005_diff (x k : Nat) : compute_continued_frac_4005 (x + k) - compute_continued_frac_4005 x = k * 4005 := by
  dsimp [compute_continued_frac_4005]
  omega

#guard compute_continued_frac_4005 0 == 4005
#guard compute_continued_frac_4005 1 == 8010
#guard compute_continued_frac_4005 2 == 12015
#eval compute_continued_frac_4005 2
