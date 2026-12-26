/-! # continued fraction approximant (order 5025)
Formal Lean 4 verification for `compute_continued_frac_5025` in rational approximation.
-/

/-- Linear recurrence model `x * 5025 + 5025` for continued fraction approximant order 5025. -/
def compute_continued_frac_5025 (x : Nat) : Nat :=
  x * 5025 + 5025

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5025_pos (x : Nat) : compute_continued_frac_5025 x > 0 := by
  dsimp [compute_continued_frac_5025]
  omega

/-- Base value at zero equals `5025`. -/
theorem compute_continued_frac_5025_zero : compute_continued_frac_5025 0 = 5025 := by
  simp [compute_continued_frac_5025]

/-- Constant-step recurrence `compute_continued_frac_5025 (x + 1) = compute_continued_frac_5025 x + 5025`. -/
theorem compute_continued_frac_5025_succ (x : Nat) : compute_continued_frac_5025 (x + 1) = compute_continued_frac_5025 x + 5025 := by
  dsimp [compute_continued_frac_5025]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5025_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5025 x < compute_continued_frac_5025 y := by
  dsimp [compute_continued_frac_5025]
  omega

/-- Injectivity of `compute_continued_frac_5025` on `Nat`. -/
theorem compute_continued_frac_5025_injective {x y : Nat} (h : compute_continued_frac_5025 x = compute_continued_frac_5025 y) : x = y := by
  dsimp [compute_continued_frac_5025] at h
  omega

/-- Factorization `compute_continued_frac_5025 x = 5025 * (x + 1)`. -/
theorem compute_continued_frac_5025_factor (x : Nat) : compute_continued_frac_5025 x = 5025 * (x + 1) := by
  dsimp [compute_continued_frac_5025]
  omega

/-- Divisibility: `5025` divides every value of `compute_continued_frac_5025`. -/
theorem compute_continued_frac_5025_dvd (x : Nat) : 5025 ∣ compute_continued_frac_5025 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5025]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_5025_sum (x y : Nat) : compute_continued_frac_5025 x + compute_continued_frac_5025 y = (x + y) * 5025 + 10050 := by
  dsimp [compute_continued_frac_5025]
  omega

#guard compute_continued_frac_5025 0 == 5025
#guard compute_continued_frac_5025 1 == 10050
#guard compute_continued_frac_5025 2 == 15075
#eval compute_continued_frac_5025 2
