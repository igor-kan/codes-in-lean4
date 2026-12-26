/-! # continued fraction approximant (order 10020)
Formal Lean 4 verification for `compute_continued_frac_10020` in rational approximation.
-/

/-- Linear recurrence model `x * 10020 + 10020` for continued fraction approximant order 10020. -/
def compute_continued_frac_10020 (x : Nat) : Nat :=
  x * 10020 + 10020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_10020_pos (x : Nat) : compute_continued_frac_10020 x > 0 := by
  dsimp [compute_continued_frac_10020]
  omega

/-- Base value at zero equals `10020`. -/
theorem compute_continued_frac_10020_zero : compute_continued_frac_10020 0 = 10020 := by
  simp [compute_continued_frac_10020]

/-- Constant-step recurrence `compute_continued_frac_10020 (x + 1) = compute_continued_frac_10020 x + 10020`. -/
theorem compute_continued_frac_10020_succ (x : Nat) : compute_continued_frac_10020 (x + 1) = compute_continued_frac_10020 x + 10020 := by
  dsimp [compute_continued_frac_10020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_10020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_10020 x < compute_continued_frac_10020 y := by
  dsimp [compute_continued_frac_10020]
  omega

/-- Injectivity of `compute_continued_frac_10020` on `Nat`. -/
theorem compute_continued_frac_10020_injective {x y : Nat} (h : compute_continued_frac_10020 x = compute_continued_frac_10020 y) : x = y := by
  dsimp [compute_continued_frac_10020] at h
  omega

/-- Factorization `compute_continued_frac_10020 x = 10020 * (x + 1)`. -/
theorem compute_continued_frac_10020_factor (x : Nat) : compute_continued_frac_10020 x = 10020 * (x + 1) := by
  dsimp [compute_continued_frac_10020]
  omega

/-- Divisibility: `10020` divides every value of `compute_continued_frac_10020`. -/
theorem compute_continued_frac_10020_dvd (x : Nat) : 10020 ∣ compute_continued_frac_10020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_10020]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_10020_sum (x y : Nat) : compute_continued_frac_10020 x + compute_continued_frac_10020 y = (x + y) * 10020 + 20040 := by
  dsimp [compute_continued_frac_10020]
  omega

#guard compute_continued_frac_10020 0 == 10020
#guard compute_continued_frac_10020 1 == 20040
#guard compute_continued_frac_10020 2 == 30060
#eval compute_continued_frac_10020 2
