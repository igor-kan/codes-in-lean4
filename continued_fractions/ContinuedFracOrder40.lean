/-! # continued fraction approximant (order 40)
Formal Lean 4 verification for `compute_continued_frac_40` in rational approximation.
-/

/-- Linear recurrence model `x * 40 + 40` for continued fraction approximant order 40. -/
def compute_continued_frac_40 (x : Nat) : Nat :=
  x * 40 + 40

/-- Positivity for every natural input. -/
theorem compute_continued_frac_40_pos (x : Nat) : compute_continued_frac_40 x > 0 := by
  dsimp [compute_continued_frac_40]
  omega

/-- Base value at zero equals `40`. -/
theorem compute_continued_frac_40_zero : compute_continued_frac_40 0 = 40 := by
  simp [compute_continued_frac_40]

/-- Constant-step recurrence `compute_continued_frac_40 (x + 1) = compute_continued_frac_40 x + 40`. -/
theorem compute_continued_frac_40_succ (x : Nat) : compute_continued_frac_40 (x + 1) = compute_continued_frac_40 x + 40 := by
  dsimp [compute_continued_frac_40]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_40_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_40 x < compute_continued_frac_40 y := by
  dsimp [compute_continued_frac_40]
  omega

/-- Injectivity of `compute_continued_frac_40` on `Nat`. -/
theorem compute_continued_frac_40_injective {x y : Nat} (h : compute_continued_frac_40 x = compute_continued_frac_40 y) : x = y := by
  dsimp [compute_continued_frac_40] at h
  omega

/-- Factorization `compute_continued_frac_40 x = 40 * (x + 1)`. -/
theorem compute_continued_frac_40_factor (x : Nat) : compute_continued_frac_40 x = 40 * (x + 1) := by
  dsimp [compute_continued_frac_40]
  omega

/-- Divisibility: `40` divides every value of `compute_continued_frac_40`. -/
theorem compute_continued_frac_40_dvd (x : Nat) : 40 ∣ compute_continued_frac_40 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_40]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_40_sum (x y : Nat) : compute_continued_frac_40 x + compute_continued_frac_40 y = (x + y) * 40 + 80 := by
  dsimp [compute_continued_frac_40]
  omega

#guard compute_continued_frac_40 0 == 40
#guard compute_continued_frac_40 1 == 80
#guard compute_continued_frac_40 2 == 120
#eval compute_continued_frac_40 2
