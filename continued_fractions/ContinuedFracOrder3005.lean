/-! # continued fraction approximant (order 3005)
Formal Lean 4 verification for `compute_continued_frac_3005` in rational approximation.
-/

/-- Linear recurrence model `x * 3005 + 3005` for continued fraction approximant order 3005. -/
def compute_continued_frac_3005 (x : Nat) : Nat :=
  x * 3005 + 3005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_3005_pos (x : Nat) : compute_continued_frac_3005 x > 0 := by
  dsimp [compute_continued_frac_3005]
  omega

/-- Base value at zero equals `3005`. -/
theorem compute_continued_frac_3005_zero : compute_continued_frac_3005 0 = 3005 := by
  simp [compute_continued_frac_3005]

/-- Constant-step recurrence `compute_continued_frac_3005 (x + 1) = compute_continued_frac_3005 x + 3005`. -/
theorem compute_continued_frac_3005_succ (x : Nat) : compute_continued_frac_3005 (x + 1) = compute_continued_frac_3005 x + 3005 := by
  dsimp [compute_continued_frac_3005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_3005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_3005 x < compute_continued_frac_3005 y := by
  dsimp [compute_continued_frac_3005]
  omega

/-- Injectivity of `compute_continued_frac_3005` on `Nat`. -/
theorem compute_continued_frac_3005_injective {x y : Nat} (h : compute_continued_frac_3005 x = compute_continued_frac_3005 y) : x = y := by
  dsimp [compute_continued_frac_3005] at h
  omega

/-- Factorization `compute_continued_frac_3005 x = 3005 * (x + 1)`. -/
theorem compute_continued_frac_3005_factor (x : Nat) : compute_continued_frac_3005 x = 3005 * (x + 1) := by
  dsimp [compute_continued_frac_3005]
  omega

/-- Divisibility: `3005` divides every value of `compute_continued_frac_3005`. -/
theorem compute_continued_frac_3005_dvd (x : Nat) : 3005 ∣ compute_continued_frac_3005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_3005]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_3005_diff (x k : Nat) : compute_continued_frac_3005 (x + k) - compute_continued_frac_3005 x = k * 3005 := by
  dsimp [compute_continued_frac_3005]
  omega

#guard compute_continued_frac_3005 0 == 3005
#guard compute_continued_frac_3005 1 == 6010
#guard compute_continued_frac_3005 2 == 9015
#eval compute_continued_frac_3005 2
