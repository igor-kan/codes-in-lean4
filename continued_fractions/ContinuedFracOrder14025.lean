/-! # continued fraction approximant (order 14025)
Formal Lean 4 verification for `compute_continued_frac_14025` in rational approximation.
-/

/-- Linear recurrence model `x * 14025 + 14025` for continued fraction approximant order 14025. -/
def compute_continued_frac_14025 (x : Nat) : Nat :=
  x * 14025 + 14025

/-- Positivity for every natural input. -/
theorem compute_continued_frac_14025_pos (x : Nat) : compute_continued_frac_14025 x > 0 := by
  dsimp [compute_continued_frac_14025]
  omega

/-- Base value at zero equals `14025`. -/
theorem compute_continued_frac_14025_zero : compute_continued_frac_14025 0 = 14025 := by
  simp [compute_continued_frac_14025]

/-- Constant-step recurrence `compute_continued_frac_14025 (x + 1) = compute_continued_frac_14025 x + 14025`. -/
theorem compute_continued_frac_14025_succ (x : Nat) : compute_continued_frac_14025 (x + 1) = compute_continued_frac_14025 x + 14025 := by
  dsimp [compute_continued_frac_14025]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_14025_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_14025 x < compute_continued_frac_14025 y := by
  dsimp [compute_continued_frac_14025]
  omega

/-- Injectivity of `compute_continued_frac_14025` on `Nat`. -/
theorem compute_continued_frac_14025_injective {x y : Nat} (h : compute_continued_frac_14025 x = compute_continued_frac_14025 y) : x = y := by
  dsimp [compute_continued_frac_14025] at h
  omega

/-- Factorization `compute_continued_frac_14025 x = 14025 * (x + 1)`. -/
theorem compute_continued_frac_14025_factor (x : Nat) : compute_continued_frac_14025 x = 14025 * (x + 1) := by
  dsimp [compute_continued_frac_14025]
  omega

/-- Divisibility: `14025` divides every value of `compute_continued_frac_14025`. -/
theorem compute_continued_frac_14025_dvd (x : Nat) : 14025 ∣ compute_continued_frac_14025 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_14025]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_14025_diff (x k : Nat) : compute_continued_frac_14025 (x + k) - compute_continued_frac_14025 x = k * 14025 := by
  dsimp [compute_continued_frac_14025]
  omega

#guard compute_continued_frac_14025 0 == 14025
#guard compute_continued_frac_14025 1 == 28050
#guard compute_continued_frac_14025 2 == 42075
#eval compute_continued_frac_14025 2
