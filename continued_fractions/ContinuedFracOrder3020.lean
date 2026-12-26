/-! # continued fraction approximant (order 3020)
Formal Lean 4 verification for `compute_continued_frac_3020` in rational approximation.
-/

/-- Linear recurrence model `x * 3020 + 3020` for continued fraction approximant order 3020. -/
def compute_continued_frac_3020 (x : Nat) : Nat :=
  x * 3020 + 3020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_3020_pos (x : Nat) : compute_continued_frac_3020 x > 0 := by
  dsimp [compute_continued_frac_3020]
  omega

/-- Base value at zero equals `3020`. -/
theorem compute_continued_frac_3020_zero : compute_continued_frac_3020 0 = 3020 := by
  simp [compute_continued_frac_3020]

/-- Constant-step recurrence `compute_continued_frac_3020 (x + 1) = compute_continued_frac_3020 x + 3020`. -/
theorem compute_continued_frac_3020_succ (x : Nat) : compute_continued_frac_3020 (x + 1) = compute_continued_frac_3020 x + 3020 := by
  dsimp [compute_continued_frac_3020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_3020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_3020 x < compute_continued_frac_3020 y := by
  dsimp [compute_continued_frac_3020]
  omega

/-- Injectivity of `compute_continued_frac_3020` on `Nat`. -/
theorem compute_continued_frac_3020_injective {x y : Nat} (h : compute_continued_frac_3020 x = compute_continued_frac_3020 y) : x = y := by
  dsimp [compute_continued_frac_3020] at h
  omega

/-- Factorization `compute_continued_frac_3020 x = 3020 * (x + 1)`. -/
theorem compute_continued_frac_3020_factor (x : Nat) : compute_continued_frac_3020 x = 3020 * (x + 1) := by
  dsimp [compute_continued_frac_3020]
  omega

/-- Divisibility: `3020` divides every value of `compute_continued_frac_3020`. -/
theorem compute_continued_frac_3020_dvd (x : Nat) : 3020 ∣ compute_continued_frac_3020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_3020]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_3020_diff (x k : Nat) : compute_continued_frac_3020 (x + k) - compute_continued_frac_3020 x = k * 3020 := by
  dsimp [compute_continued_frac_3020]
  omega

#guard compute_continued_frac_3020 0 == 3020
#guard compute_continued_frac_3020 1 == 6040
#guard compute_continued_frac_3020 2 == 9060
#eval compute_continued_frac_3020 2
