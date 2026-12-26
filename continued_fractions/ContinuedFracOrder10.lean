/-! # continued fraction approximant (order 10)
Formal Lean 4 verification for `compute_continued_frac_10` in rational approximation.
-/

/-- Linear recurrence model `x * 10 + 10` for continued fraction approximant order 10. -/
def compute_continued_frac_10 (x : Nat) : Nat :=
  x * 10 + 10

/-- Positivity for every natural input. -/
theorem compute_continued_frac_10_pos (x : Nat) : compute_continued_frac_10 x > 0 := by
  dsimp [compute_continued_frac_10]
  omega

/-- Base value at zero equals `10`. -/
theorem compute_continued_frac_10_zero : compute_continued_frac_10 0 = 10 := by
  simp [compute_continued_frac_10]

/-- Constant-step recurrence `compute_continued_frac_10 (x + 1) = compute_continued_frac_10 x + 10`. -/
theorem compute_continued_frac_10_succ (x : Nat) : compute_continued_frac_10 (x + 1) = compute_continued_frac_10 x + 10 := by
  dsimp [compute_continued_frac_10]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_10_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_10 x < compute_continued_frac_10 y := by
  dsimp [compute_continued_frac_10]
  omega

/-- Injectivity of `compute_continued_frac_10` on `Nat`. -/
theorem compute_continued_frac_10_injective {x y : Nat} (h : compute_continued_frac_10 x = compute_continued_frac_10 y) : x = y := by
  dsimp [compute_continued_frac_10] at h
  omega

/-- Factorization `compute_continued_frac_10 x = 10 * (x + 1)`. -/
theorem compute_continued_frac_10_factor (x : Nat) : compute_continued_frac_10 x = 10 * (x + 1) := by
  dsimp [compute_continued_frac_10]
  omega

/-- Divisibility: `10` divides every value of `compute_continued_frac_10`. -/
theorem compute_continued_frac_10_dvd (x : Nat) : 10 ∣ compute_continued_frac_10 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_10]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_10_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_10 x ≤ compute_continued_frac_10 y := by
  dsimp [compute_continued_frac_10]
  omega

#guard compute_continued_frac_10 0 == 10
#guard compute_continued_frac_10 1 == 20
#guard compute_continued_frac_10 2 == 30
#eval compute_continued_frac_10 2
