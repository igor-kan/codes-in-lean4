/-! # continued fraction approximant (order 12020)
Formal Lean 4 verification for `compute_continued_frac_12020` in rational approximation.
-/

/-- Linear recurrence model `x * 12020 + 12020` for continued fraction approximant order 12020. -/
def compute_continued_frac_12020 (x : Nat) : Nat :=
  x * 12020 + 12020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_12020_pos (x : Nat) : compute_continued_frac_12020 x > 0 := by
  dsimp [compute_continued_frac_12020]
  omega

/-- Base value at zero equals `12020`. -/
theorem compute_continued_frac_12020_zero : compute_continued_frac_12020 0 = 12020 := by
  simp [compute_continued_frac_12020]

/-- Constant-step recurrence `compute_continued_frac_12020 (x + 1) = compute_continued_frac_12020 x + 12020`. -/
theorem compute_continued_frac_12020_succ (x : Nat) : compute_continued_frac_12020 (x + 1) = compute_continued_frac_12020 x + 12020 := by
  dsimp [compute_continued_frac_12020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_12020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_12020 x < compute_continued_frac_12020 y := by
  dsimp [compute_continued_frac_12020]
  omega

/-- Injectivity of `compute_continued_frac_12020` on `Nat`. -/
theorem compute_continued_frac_12020_injective {x y : Nat} (h : compute_continued_frac_12020 x = compute_continued_frac_12020 y) : x = y := by
  dsimp [compute_continued_frac_12020] at h
  omega

/-- Factorization `compute_continued_frac_12020 x = 12020 * (x + 1)`. -/
theorem compute_continued_frac_12020_factor (x : Nat) : compute_continued_frac_12020 x = 12020 * (x + 1) := by
  dsimp [compute_continued_frac_12020]
  omega

/-- Divisibility: `12020` divides every value of `compute_continued_frac_12020`. -/
theorem compute_continued_frac_12020_dvd (x : Nat) : 12020 ∣ compute_continued_frac_12020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_12020]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_12020_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_12020 x ≤ compute_continued_frac_12020 y := by
  dsimp [compute_continued_frac_12020]
  omega

#guard compute_continued_frac_12020 0 == 12020
#guard compute_continued_frac_12020 1 == 24040
#guard compute_continued_frac_12020 2 == 36060
#eval compute_continued_frac_12020 2
