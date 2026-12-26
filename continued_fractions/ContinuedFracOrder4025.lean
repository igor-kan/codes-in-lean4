/-! # continued fraction approximant (order 4025)
Formal Lean 4 verification for `compute_continued_frac_4025` in rational approximation.
-/

/-- Linear recurrence model `x * 4025 + 4025` for continued fraction approximant order 4025. -/
def compute_continued_frac_4025 (x : Nat) : Nat :=
  x * 4025 + 4025

/-- Positivity for every natural input. -/
theorem compute_continued_frac_4025_pos (x : Nat) : compute_continued_frac_4025 x > 0 := by
  dsimp [compute_continued_frac_4025]
  omega

/-- Base value at zero equals `4025`. -/
theorem compute_continued_frac_4025_zero : compute_continued_frac_4025 0 = 4025 := by
  simp [compute_continued_frac_4025]

/-- Constant-step recurrence `compute_continued_frac_4025 (x + 1) = compute_continued_frac_4025 x + 4025`. -/
theorem compute_continued_frac_4025_succ (x : Nat) : compute_continued_frac_4025 (x + 1) = compute_continued_frac_4025 x + 4025 := by
  dsimp [compute_continued_frac_4025]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_4025_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_4025 x < compute_continued_frac_4025 y := by
  dsimp [compute_continued_frac_4025]
  omega

/-- Injectivity of `compute_continued_frac_4025` on `Nat`. -/
theorem compute_continued_frac_4025_injective {x y : Nat} (h : compute_continued_frac_4025 x = compute_continued_frac_4025 y) : x = y := by
  dsimp [compute_continued_frac_4025] at h
  omega

/-- Factorization `compute_continued_frac_4025 x = 4025 * (x + 1)`. -/
theorem compute_continued_frac_4025_factor (x : Nat) : compute_continued_frac_4025 x = 4025 * (x + 1) := by
  dsimp [compute_continued_frac_4025]
  omega

/-- Divisibility: `4025` divides every value of `compute_continued_frac_4025`. -/
theorem compute_continued_frac_4025_dvd (x : Nat) : 4025 ∣ compute_continued_frac_4025 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_4025]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_4025_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_4025 x ≤ compute_continued_frac_4025 y := by
  dsimp [compute_continued_frac_4025]
  omega

#guard compute_continued_frac_4025 0 == 4025
#guard compute_continued_frac_4025 1 == 8050
#guard compute_continued_frac_4025 2 == 12075
#eval compute_continued_frac_4025 2
