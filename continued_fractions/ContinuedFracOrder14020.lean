/-! # continued fraction approximant (order 14020)
Formal Lean 4 verification for `compute_continued_frac_14020` in rational approximation.
-/

/-- Linear recurrence model `x * 14020 + 14020` for continued fraction approximant order 14020. -/
def compute_continued_frac_14020 (x : Nat) : Nat :=
  x * 14020 + 14020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_14020_pos (x : Nat) : compute_continued_frac_14020 x > 0 := by
  dsimp [compute_continued_frac_14020]
  omega

/-- Base value at zero equals `14020`. -/
theorem compute_continued_frac_14020_zero : compute_continued_frac_14020 0 = 14020 := by
  simp [compute_continued_frac_14020]

/-- Constant-step recurrence `compute_continued_frac_14020 (x + 1) = compute_continued_frac_14020 x + 14020`. -/
theorem compute_continued_frac_14020_succ (x : Nat) : compute_continued_frac_14020 (x + 1) = compute_continued_frac_14020 x + 14020 := by
  dsimp [compute_continued_frac_14020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_14020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_14020 x < compute_continued_frac_14020 y := by
  dsimp [compute_continued_frac_14020]
  omega

/-- Injectivity of `compute_continued_frac_14020` on `Nat`. -/
theorem compute_continued_frac_14020_injective {x y : Nat} (h : compute_continued_frac_14020 x = compute_continued_frac_14020 y) : x = y := by
  dsimp [compute_continued_frac_14020] at h
  omega

/-- Factorization `compute_continued_frac_14020 x = 14020 * (x + 1)`. -/
theorem compute_continued_frac_14020_factor (x : Nat) : compute_continued_frac_14020 x = 14020 * (x + 1) := by
  dsimp [compute_continued_frac_14020]
  omega

/-- Divisibility: `14020` divides every value of `compute_continued_frac_14020`. -/
theorem compute_continued_frac_14020_dvd (x : Nat) : 14020 ∣ compute_continued_frac_14020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_14020]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_14020_sum (x y : Nat) : compute_continued_frac_14020 x + compute_continued_frac_14020 y = (x + y) * 14020 + 28040 := by
  dsimp [compute_continued_frac_14020]
  omega

#guard compute_continued_frac_14020 0 == 14020
#guard compute_continued_frac_14020 1 == 28040
#guard compute_continued_frac_14020 2 == 42060
#eval compute_continued_frac_14020 2
