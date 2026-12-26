/-! # continued fraction approximant (order 4030)
Formal Lean 4 verification for `compute_continued_frac_4030` in rational approximation.
-/

/-- Linear recurrence model `x * 4030 + 4030` for continued fraction approximant order 4030. -/
def compute_continued_frac_4030 (x : Nat) : Nat :=
  x * 4030 + 4030

/-- Positivity for every natural input. -/
theorem compute_continued_frac_4030_pos (x : Nat) : compute_continued_frac_4030 x > 0 := by
  dsimp [compute_continued_frac_4030]
  omega

/-- Base value at zero equals `4030`. -/
theorem compute_continued_frac_4030_zero : compute_continued_frac_4030 0 = 4030 := by
  simp [compute_continued_frac_4030]

/-- Constant-step recurrence `compute_continued_frac_4030 (x + 1) = compute_continued_frac_4030 x + 4030`. -/
theorem compute_continued_frac_4030_succ (x : Nat) : compute_continued_frac_4030 (x + 1) = compute_continued_frac_4030 x + 4030 := by
  dsimp [compute_continued_frac_4030]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_4030_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_4030 x < compute_continued_frac_4030 y := by
  dsimp [compute_continued_frac_4030]
  omega

/-- Injectivity of `compute_continued_frac_4030` on `Nat`. -/
theorem compute_continued_frac_4030_injective {x y : Nat} (h : compute_continued_frac_4030 x = compute_continued_frac_4030 y) : x = y := by
  dsimp [compute_continued_frac_4030] at h
  omega

/-- Factorization `compute_continued_frac_4030 x = 4030 * (x + 1)`. -/
theorem compute_continued_frac_4030_factor (x : Nat) : compute_continued_frac_4030 x = 4030 * (x + 1) := by
  dsimp [compute_continued_frac_4030]
  omega

/-- Divisibility: `4030` divides every value of `compute_continued_frac_4030`. -/
theorem compute_continued_frac_4030_dvd (x : Nat) : 4030 ∣ compute_continued_frac_4030 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_4030]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_4030_sum (x y : Nat) : compute_continued_frac_4030 x + compute_continued_frac_4030 y = (x + y) * 4030 + 8060 := by
  dsimp [compute_continued_frac_4030]
  omega

#guard compute_continued_frac_4030 0 == 4030
#guard compute_continued_frac_4030 1 == 8060
#guard compute_continued_frac_4030 2 == 12090
#eval compute_continued_frac_4030 2
