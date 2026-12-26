/-! # continued fraction approximant (order 2020)
Formal Lean 4 verification for `compute_continued_frac_2020` in rational approximation.
-/

/-- Linear recurrence model `x * 2020 + 2020` for continued fraction approximant order 2020. -/
def compute_continued_frac_2020 (x : Nat) : Nat :=
  x * 2020 + 2020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_2020_pos (x : Nat) : compute_continued_frac_2020 x > 0 := by
  dsimp [compute_continued_frac_2020]
  omega

/-- Base value at zero equals `2020`. -/
theorem compute_continued_frac_2020_zero : compute_continued_frac_2020 0 = 2020 := by
  simp [compute_continued_frac_2020]

/-- Constant-step recurrence `compute_continued_frac_2020 (x + 1) = compute_continued_frac_2020 x + 2020`. -/
theorem compute_continued_frac_2020_succ (x : Nat) : compute_continued_frac_2020 (x + 1) = compute_continued_frac_2020 x + 2020 := by
  dsimp [compute_continued_frac_2020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_2020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_2020 x < compute_continued_frac_2020 y := by
  dsimp [compute_continued_frac_2020]
  omega

/-- Injectivity of `compute_continued_frac_2020` on `Nat`. -/
theorem compute_continued_frac_2020_injective {x y : Nat} (h : compute_continued_frac_2020 x = compute_continued_frac_2020 y) : x = y := by
  dsimp [compute_continued_frac_2020] at h
  omega

/-- Factorization `compute_continued_frac_2020 x = 2020 * (x + 1)`. -/
theorem compute_continued_frac_2020_factor (x : Nat) : compute_continued_frac_2020 x = 2020 * (x + 1) := by
  dsimp [compute_continued_frac_2020]
  omega

/-- Divisibility: `2020` divides every value of `compute_continued_frac_2020`. -/
theorem compute_continued_frac_2020_dvd (x : Nat) : 2020 ∣ compute_continued_frac_2020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_2020]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_2020_diff (x k : Nat) : compute_continued_frac_2020 (x + k) - compute_continued_frac_2020 x = k * 2020 := by
  dsimp [compute_continued_frac_2020]
  omega

#guard compute_continued_frac_2020 0 == 2020
#guard compute_continued_frac_2020 1 == 4040
#guard compute_continued_frac_2020 2 == 6060
#eval compute_continued_frac_2020 2
