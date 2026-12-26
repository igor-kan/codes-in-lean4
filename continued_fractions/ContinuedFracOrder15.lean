/-! # continued fraction approximant (order 15)
Formal Lean 4 verification for `compute_continued_frac_15` in rational approximation.
-/

/-- Linear recurrence model `x * 15 + 15` for continued fraction approximant order 15. -/
def compute_continued_frac_15 (x : Nat) : Nat :=
  x * 15 + 15

/-- Positivity for every natural input. -/
theorem compute_continued_frac_15_pos (x : Nat) : compute_continued_frac_15 x > 0 := by
  dsimp [compute_continued_frac_15]
  omega

/-- Base value at zero equals `15`. -/
theorem compute_continued_frac_15_zero : compute_continued_frac_15 0 = 15 := by
  simp [compute_continued_frac_15]

/-- Constant-step recurrence `compute_continued_frac_15 (x + 1) = compute_continued_frac_15 x + 15`. -/
theorem compute_continued_frac_15_succ (x : Nat) : compute_continued_frac_15 (x + 1) = compute_continued_frac_15 x + 15 := by
  dsimp [compute_continued_frac_15]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_15_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_15 x < compute_continued_frac_15 y := by
  dsimp [compute_continued_frac_15]
  omega

/-- Injectivity of `compute_continued_frac_15` on `Nat`. -/
theorem compute_continued_frac_15_injective {x y : Nat} (h : compute_continued_frac_15 x = compute_continued_frac_15 y) : x = y := by
  dsimp [compute_continued_frac_15] at h
  omega

/-- Factorization `compute_continued_frac_15 x = 15 * (x + 1)`. -/
theorem compute_continued_frac_15_factor (x : Nat) : compute_continued_frac_15 x = 15 * (x + 1) := by
  dsimp [compute_continued_frac_15]
  omega

/-- Divisibility: `15` divides every value of `compute_continued_frac_15`. -/
theorem compute_continued_frac_15_dvd (x : Nat) : 15 ∣ compute_continued_frac_15 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_15]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_15_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_15 x ≤ compute_continued_frac_15 y := by
  dsimp [compute_continued_frac_15]
  omega

#guard compute_continued_frac_15 0 == 15
#guard compute_continued_frac_15 1 == 30
#guard compute_continued_frac_15 2 == 45
#eval compute_continued_frac_15 2
