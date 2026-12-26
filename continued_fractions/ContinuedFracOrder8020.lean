/-! # continued fraction approximant (order 8020)
Formal Lean 4 verification for `compute_continued_frac_8020` in rational approximation.
-/

/-- Linear recurrence model `x * 8020 + 8020` for continued fraction approximant order 8020. -/
def compute_continued_frac_8020 (x : Nat) : Nat :=
  x * 8020 + 8020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_8020_pos (x : Nat) : compute_continued_frac_8020 x > 0 := by
  dsimp [compute_continued_frac_8020]
  omega

/-- Base value at zero equals `8020`. -/
theorem compute_continued_frac_8020_zero : compute_continued_frac_8020 0 = 8020 := by
  simp [compute_continued_frac_8020]

/-- Constant-step recurrence `compute_continued_frac_8020 (x + 1) = compute_continued_frac_8020 x + 8020`. -/
theorem compute_continued_frac_8020_succ (x : Nat) : compute_continued_frac_8020 (x + 1) = compute_continued_frac_8020 x + 8020 := by
  dsimp [compute_continued_frac_8020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_8020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_8020 x < compute_continued_frac_8020 y := by
  dsimp [compute_continued_frac_8020]
  omega

/-- Injectivity of `compute_continued_frac_8020` on `Nat`. -/
theorem compute_continued_frac_8020_injective {x y : Nat} (h : compute_continued_frac_8020 x = compute_continued_frac_8020 y) : x = y := by
  dsimp [compute_continued_frac_8020] at h
  omega

/-- Factorization `compute_continued_frac_8020 x = 8020 * (x + 1)`. -/
theorem compute_continued_frac_8020_factor (x : Nat) : compute_continued_frac_8020 x = 8020 * (x + 1) := by
  dsimp [compute_continued_frac_8020]
  omega

/-- Divisibility: `8020` divides every value of `compute_continued_frac_8020`. -/
theorem compute_continued_frac_8020_dvd (x : Nat) : 8020 ∣ compute_continued_frac_8020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_8020]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_8020_sum (x y : Nat) : compute_continued_frac_8020 x + compute_continued_frac_8020 y = (x + y) * 8020 + 16040 := by
  dsimp [compute_continued_frac_8020]
  omega

#guard compute_continued_frac_8020 0 == 8020
#guard compute_continued_frac_8020 1 == 16040
#guard compute_continued_frac_8020 2 == 24060
#eval compute_continued_frac_8020 2
