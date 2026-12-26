/-! # continued fraction approximant (order 9010)
Formal Lean 4 verification for `compute_continued_frac_9010` in rational approximation.
-/

/-- Linear recurrence model `x * 9010 + 9010` for continued fraction approximant order 9010. -/
def compute_continued_frac_9010 (x : Nat) : Nat :=
  x * 9010 + 9010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_9010_pos (x : Nat) : compute_continued_frac_9010 x > 0 := by
  dsimp [compute_continued_frac_9010]
  omega

/-- Base value at zero equals `9010`. -/
theorem compute_continued_frac_9010_zero : compute_continued_frac_9010 0 = 9010 := by
  simp [compute_continued_frac_9010]

/-- Constant-step recurrence `compute_continued_frac_9010 (x + 1) = compute_continued_frac_9010 x + 9010`. -/
theorem compute_continued_frac_9010_succ (x : Nat) : compute_continued_frac_9010 (x + 1) = compute_continued_frac_9010 x + 9010 := by
  dsimp [compute_continued_frac_9010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_9010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_9010 x < compute_continued_frac_9010 y := by
  dsimp [compute_continued_frac_9010]
  omega

/-- Injectivity of `compute_continued_frac_9010` on `Nat`. -/
theorem compute_continued_frac_9010_injective {x y : Nat} (h : compute_continued_frac_9010 x = compute_continued_frac_9010 y) : x = y := by
  dsimp [compute_continued_frac_9010] at h
  omega

/-- Factorization `compute_continued_frac_9010 x = 9010 * (x + 1)`. -/
theorem compute_continued_frac_9010_factor (x : Nat) : compute_continued_frac_9010 x = 9010 * (x + 1) := by
  dsimp [compute_continued_frac_9010]
  omega

/-- Divisibility: `9010` divides every value of `compute_continued_frac_9010`. -/
theorem compute_continued_frac_9010_dvd (x : Nat) : 9010 ∣ compute_continued_frac_9010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_9010]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_9010_sum (x y : Nat) : compute_continued_frac_9010 x + compute_continued_frac_9010 y = (x + y) * 9010 + 18020 := by
  dsimp [compute_continued_frac_9010]
  omega

#guard compute_continued_frac_9010 0 == 9010
#guard compute_continued_frac_9010 1 == 18020
#guard compute_continued_frac_9010 2 == 27030
#eval compute_continued_frac_9010 2
