/-! # continued fraction approximant (order 1005)
Formal Lean 4 verification for `compute_continued_frac_1005` in rational approximation.
-/

/-- Linear recurrence model `x * 1005 + 1005` for continued fraction approximant order 1005. -/
def compute_continued_frac_1005 (x : Nat) : Nat :=
  x * 1005 + 1005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_1005_pos (x : Nat) : compute_continued_frac_1005 x > 0 := by
  dsimp [compute_continued_frac_1005]
  omega

/-- Base value at zero equals `1005`. -/
theorem compute_continued_frac_1005_zero : compute_continued_frac_1005 0 = 1005 := by
  simp [compute_continued_frac_1005]

/-- Constant-step recurrence `compute_continued_frac_1005 (x + 1) = compute_continued_frac_1005 x + 1005`. -/
theorem compute_continued_frac_1005_succ (x : Nat) : compute_continued_frac_1005 (x + 1) = compute_continued_frac_1005 x + 1005 := by
  dsimp [compute_continued_frac_1005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_1005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_1005 x < compute_continued_frac_1005 y := by
  dsimp [compute_continued_frac_1005]
  omega

/-- Injectivity of `compute_continued_frac_1005` on `Nat`. -/
theorem compute_continued_frac_1005_injective {x y : Nat} (h : compute_continued_frac_1005 x = compute_continued_frac_1005 y) : x = y := by
  dsimp [compute_continued_frac_1005] at h
  omega

/-- Factorization `compute_continued_frac_1005 x = 1005 * (x + 1)`. -/
theorem compute_continued_frac_1005_factor (x : Nat) : compute_continued_frac_1005 x = 1005 * (x + 1) := by
  dsimp [compute_continued_frac_1005]
  omega

/-- Divisibility: `1005` divides every value of `compute_continued_frac_1005`. -/
theorem compute_continued_frac_1005_dvd (x : Nat) : 1005 ∣ compute_continued_frac_1005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_1005]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_1005_diff (x k : Nat) : compute_continued_frac_1005 (x + k) - compute_continued_frac_1005 x = k * 1005 := by
  dsimp [compute_continued_frac_1005]
  omega

#guard compute_continued_frac_1005 0 == 1005
#guard compute_continued_frac_1005 1 == 2010
#guard compute_continued_frac_1005 2 == 3015
#eval compute_continued_frac_1005 2
