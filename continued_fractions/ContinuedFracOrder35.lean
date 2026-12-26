/-! # continued fraction approximant (order 35)
Formal Lean 4 verification for `compute_continued_frac_35` in rational approximation.
-/

/-- Linear recurrence model `x * 35 + 35` for continued fraction approximant order 35. -/
def compute_continued_frac_35 (x : Nat) : Nat :=
  x * 35 + 35

/-- Positivity for every natural input. -/
theorem compute_continued_frac_35_pos (x : Nat) : compute_continued_frac_35 x > 0 := by
  dsimp [compute_continued_frac_35]
  omega

/-- Base value at zero equals `35`. -/
theorem compute_continued_frac_35_zero : compute_continued_frac_35 0 = 35 := by
  simp [compute_continued_frac_35]

/-- Constant-step recurrence `compute_continued_frac_35 (x + 1) = compute_continued_frac_35 x + 35`. -/
theorem compute_continued_frac_35_succ (x : Nat) : compute_continued_frac_35 (x + 1) = compute_continued_frac_35 x + 35 := by
  dsimp [compute_continued_frac_35]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_35_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_35 x < compute_continued_frac_35 y := by
  dsimp [compute_continued_frac_35]
  omega

/-- Injectivity of `compute_continued_frac_35` on `Nat`. -/
theorem compute_continued_frac_35_injective {x y : Nat} (h : compute_continued_frac_35 x = compute_continued_frac_35 y) : x = y := by
  dsimp [compute_continued_frac_35] at h
  omega

/-- Factorization `compute_continued_frac_35 x = 35 * (x + 1)`. -/
theorem compute_continued_frac_35_factor (x : Nat) : compute_continued_frac_35 x = 35 * (x + 1) := by
  dsimp [compute_continued_frac_35]
  omega

/-- Divisibility: `35` divides every value of `compute_continued_frac_35`. -/
theorem compute_continued_frac_35_dvd (x : Nat) : 35 ∣ compute_continued_frac_35 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_35]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_35_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_35 x ≤ compute_continued_frac_35 y := by
  dsimp [compute_continued_frac_35]
  omega

#guard compute_continued_frac_35 0 == 35
#guard compute_continued_frac_35 1 == 70
#guard compute_continued_frac_35 2 == 105
#eval compute_continued_frac_35 2
