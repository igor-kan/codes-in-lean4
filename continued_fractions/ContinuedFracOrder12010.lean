/-! # continued fraction approximant (order 12010)
Formal Lean 4 verification for `compute_continued_frac_12010` in rational approximation.
-/

/-- Linear recurrence model `x * 12010 + 12010` for continued fraction approximant order 12010. -/
def compute_continued_frac_12010 (x : Nat) : Nat :=
  x * 12010 + 12010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_12010_pos (x : Nat) : compute_continued_frac_12010 x > 0 := by
  dsimp [compute_continued_frac_12010]
  omega

/-- Base value at zero equals `12010`. -/
theorem compute_continued_frac_12010_zero : compute_continued_frac_12010 0 = 12010 := by
  simp [compute_continued_frac_12010]

/-- Constant-step recurrence `compute_continued_frac_12010 (x + 1) = compute_continued_frac_12010 x + 12010`. -/
theorem compute_continued_frac_12010_succ (x : Nat) : compute_continued_frac_12010 (x + 1) = compute_continued_frac_12010 x + 12010 := by
  dsimp [compute_continued_frac_12010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_12010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_12010 x < compute_continued_frac_12010 y := by
  dsimp [compute_continued_frac_12010]
  omega

/-- Injectivity of `compute_continued_frac_12010` on `Nat`. -/
theorem compute_continued_frac_12010_injective {x y : Nat} (h : compute_continued_frac_12010 x = compute_continued_frac_12010 y) : x = y := by
  dsimp [compute_continued_frac_12010] at h
  omega

/-- Factorization `compute_continued_frac_12010 x = 12010 * (x + 1)`. -/
theorem compute_continued_frac_12010_factor (x : Nat) : compute_continued_frac_12010 x = 12010 * (x + 1) := by
  dsimp [compute_continued_frac_12010]
  omega

/-- Divisibility: `12010` divides every value of `compute_continued_frac_12010`. -/
theorem compute_continued_frac_12010_dvd (x : Nat) : 12010 ∣ compute_continued_frac_12010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_12010]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_12010_sum (x y : Nat) : compute_continued_frac_12010 x + compute_continued_frac_12010 y = (x + y) * 12010 + 24020 := by
  dsimp [compute_continued_frac_12010]
  omega

#guard compute_continued_frac_12010 0 == 12010
#guard compute_continued_frac_12010 1 == 24020
#guard compute_continued_frac_12010 2 == 36030
#eval compute_continued_frac_12010 2
