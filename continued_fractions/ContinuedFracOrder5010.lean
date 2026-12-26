/-! # continued fraction approximant (order 5010)
Formal Lean 4 verification for `compute_continued_frac_5010` in rational approximation.
-/

/-- Linear recurrence model `x * 5010 + 5010` for continued fraction approximant order 5010. -/
def compute_continued_frac_5010 (x : Nat) : Nat :=
  x * 5010 + 5010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5010_pos (x : Nat) : compute_continued_frac_5010 x > 0 := by
  dsimp [compute_continued_frac_5010]
  omega

/-- Base value at zero equals `5010`. -/
theorem compute_continued_frac_5010_zero : compute_continued_frac_5010 0 = 5010 := by
  simp [compute_continued_frac_5010]

/-- Constant-step recurrence `compute_continued_frac_5010 (x + 1) = compute_continued_frac_5010 x + 5010`. -/
theorem compute_continued_frac_5010_succ (x : Nat) : compute_continued_frac_5010 (x + 1) = compute_continued_frac_5010 x + 5010 := by
  dsimp [compute_continued_frac_5010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5010 x < compute_continued_frac_5010 y := by
  dsimp [compute_continued_frac_5010]
  omega

/-- Injectivity of `compute_continued_frac_5010` on `Nat`. -/
theorem compute_continued_frac_5010_injective {x y : Nat} (h : compute_continued_frac_5010 x = compute_continued_frac_5010 y) : x = y := by
  dsimp [compute_continued_frac_5010] at h
  omega

/-- Factorization `compute_continued_frac_5010 x = 5010 * (x + 1)`. -/
theorem compute_continued_frac_5010_factor (x : Nat) : compute_continued_frac_5010 x = 5010 * (x + 1) := by
  dsimp [compute_continued_frac_5010]
  omega

/-- Divisibility: `5010` divides every value of `compute_continued_frac_5010`. -/
theorem compute_continued_frac_5010_dvd (x : Nat) : 5010 ∣ compute_continued_frac_5010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5010]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_5010_sum (x y : Nat) : compute_continued_frac_5010 x + compute_continued_frac_5010 y = (x + y) * 5010 + 10020 := by
  dsimp [compute_continued_frac_5010]
  omega

#guard compute_continued_frac_5010 0 == 5010
#guard compute_continued_frac_5010 1 == 10020
#guard compute_continued_frac_5010 2 == 15030
#eval compute_continued_frac_5010 2
