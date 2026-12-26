/-! # continued fraction approximant (order 8025)
Formal Lean 4 verification for `compute_continued_frac_8025` in rational approximation.
-/

/-- Linear recurrence model `x * 8025 + 8025` for continued fraction approximant order 8025. -/
def compute_continued_frac_8025 (x : Nat) : Nat :=
  x * 8025 + 8025

/-- Positivity for every natural input. -/
theorem compute_continued_frac_8025_pos (x : Nat) : compute_continued_frac_8025 x > 0 := by
  dsimp [compute_continued_frac_8025]
  omega

/-- Base value at zero equals `8025`. -/
theorem compute_continued_frac_8025_zero : compute_continued_frac_8025 0 = 8025 := by
  simp [compute_continued_frac_8025]

/-- Constant-step recurrence `compute_continued_frac_8025 (x + 1) = compute_continued_frac_8025 x + 8025`. -/
theorem compute_continued_frac_8025_succ (x : Nat) : compute_continued_frac_8025 (x + 1) = compute_continued_frac_8025 x + 8025 := by
  dsimp [compute_continued_frac_8025]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_8025_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_8025 x < compute_continued_frac_8025 y := by
  dsimp [compute_continued_frac_8025]
  omega

/-- Injectivity of `compute_continued_frac_8025` on `Nat`. -/
theorem compute_continued_frac_8025_injective {x y : Nat} (h : compute_continued_frac_8025 x = compute_continued_frac_8025 y) : x = y := by
  dsimp [compute_continued_frac_8025] at h
  omega

/-- Factorization `compute_continued_frac_8025 x = 8025 * (x + 1)`. -/
theorem compute_continued_frac_8025_factor (x : Nat) : compute_continued_frac_8025 x = 8025 * (x + 1) := by
  dsimp [compute_continued_frac_8025]
  omega

/-- Divisibility: `8025` divides every value of `compute_continued_frac_8025`. -/
theorem compute_continued_frac_8025_dvd (x : Nat) : 8025 ∣ compute_continued_frac_8025 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_8025]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_8025_diff (x k : Nat) : compute_continued_frac_8025 (x + k) - compute_continued_frac_8025 x = k * 8025 := by
  dsimp [compute_continued_frac_8025]
  omega

#guard compute_continued_frac_8025 0 == 8025
#guard compute_continued_frac_8025 1 == 16050
#guard compute_continued_frac_8025 2 == 24075
#eval compute_continued_frac_8025 2
