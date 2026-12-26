/-! # continued fraction approximant (order 510)
Formal Lean 4 verification for `compute_continued_frac_510` in rational approximation.
-/

/-- Linear recurrence model `x * 510 + 510` for continued fraction approximant order 510. -/
def compute_continued_frac_510 (x : Nat) : Nat :=
  x * 510 + 510

/-- Positivity for every natural input. -/
theorem compute_continued_frac_510_pos (x : Nat) : compute_continued_frac_510 x > 0 := by
  dsimp [compute_continued_frac_510]
  omega

/-- Base value at zero equals `510`. -/
theorem compute_continued_frac_510_zero : compute_continued_frac_510 0 = 510 := by
  simp [compute_continued_frac_510]

/-- Constant-step recurrence `compute_continued_frac_510 (x + 1) = compute_continued_frac_510 x + 510`. -/
theorem compute_continued_frac_510_succ (x : Nat) : compute_continued_frac_510 (x + 1) = compute_continued_frac_510 x + 510 := by
  dsimp [compute_continued_frac_510]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_510_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_510 x < compute_continued_frac_510 y := by
  dsimp [compute_continued_frac_510]
  omega

/-- Injectivity of `compute_continued_frac_510` on `Nat`. -/
theorem compute_continued_frac_510_injective {x y : Nat} (h : compute_continued_frac_510 x = compute_continued_frac_510 y) : x = y := by
  dsimp [compute_continued_frac_510] at h
  omega

/-- Factorization `compute_continued_frac_510 x = 510 * (x + 1)`. -/
theorem compute_continued_frac_510_factor (x : Nat) : compute_continued_frac_510 x = 510 * (x + 1) := by
  dsimp [compute_continued_frac_510]
  omega

/-- Divisibility: `510` divides every value of `compute_continued_frac_510`. -/
theorem compute_continued_frac_510_dvd (x : Nat) : 510 ∣ compute_continued_frac_510 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_510]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_510_sum (x y : Nat) : compute_continued_frac_510 x + compute_continued_frac_510 y = (x + y) * 510 + 1020 := by
  dsimp [compute_continued_frac_510]
  omega

#guard compute_continued_frac_510 0 == 510
#guard compute_continued_frac_510 1 == 1020
#guard compute_continued_frac_510 2 == 1530
#eval compute_continued_frac_510 2
