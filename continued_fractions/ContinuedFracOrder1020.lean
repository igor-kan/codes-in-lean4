/-! # continued fraction approximant (order 1020)
Formal Lean 4 verification for `compute_continued_frac_1020` in rational approximation.
-/

/-- Linear recurrence model `x * 1020 + 1020` for continued fraction approximant order 1020. -/
def compute_continued_frac_1020 (x : Nat) : Nat :=
  x * 1020 + 1020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_1020_pos (x : Nat) : compute_continued_frac_1020 x > 0 := by
  dsimp [compute_continued_frac_1020]
  omega

/-- Base value at zero equals `1020`. -/
theorem compute_continued_frac_1020_zero : compute_continued_frac_1020 0 = 1020 := by
  simp [compute_continued_frac_1020]

/-- Constant-step recurrence `compute_continued_frac_1020 (x + 1) = compute_continued_frac_1020 x + 1020`. -/
theorem compute_continued_frac_1020_succ (x : Nat) : compute_continued_frac_1020 (x + 1) = compute_continued_frac_1020 x + 1020 := by
  dsimp [compute_continued_frac_1020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_1020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_1020 x < compute_continued_frac_1020 y := by
  dsimp [compute_continued_frac_1020]
  omega

/-- Injectivity of `compute_continued_frac_1020` on `Nat`. -/
theorem compute_continued_frac_1020_injective {x y : Nat} (h : compute_continued_frac_1020 x = compute_continued_frac_1020 y) : x = y := by
  dsimp [compute_continued_frac_1020] at h
  omega

/-- Factorization `compute_continued_frac_1020 x = 1020 * (x + 1)`. -/
theorem compute_continued_frac_1020_factor (x : Nat) : compute_continued_frac_1020 x = 1020 * (x + 1) := by
  dsimp [compute_continued_frac_1020]
  omega

/-- Divisibility: `1020` divides every value of `compute_continued_frac_1020`. -/
theorem compute_continued_frac_1020_dvd (x : Nat) : 1020 ∣ compute_continued_frac_1020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_1020]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_1020_diff (x k : Nat) : compute_continued_frac_1020 (x + k) - compute_continued_frac_1020 x = k * 1020 := by
  dsimp [compute_continued_frac_1020]
  omega

#guard compute_continued_frac_1020 0 == 1020
#guard compute_continued_frac_1020 1 == 2040
#guard compute_continued_frac_1020 2 == 3060
#eval compute_continued_frac_1020 2
