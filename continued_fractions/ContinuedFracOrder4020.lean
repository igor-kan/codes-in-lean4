/-! # continued fraction approximant (order 4020)
Formal Lean 4 verification for `compute_continued_frac_4020` in rational approximation.
-/

/-- Linear recurrence model `x * 4020 + 4020` for continued fraction approximant order 4020. -/
def compute_continued_frac_4020 (x : Nat) : Nat :=
  x * 4020 + 4020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_4020_pos (x : Nat) : compute_continued_frac_4020 x > 0 := by
  dsimp [compute_continued_frac_4020]
  omega

/-- Base value at zero equals `4020`. -/
theorem compute_continued_frac_4020_zero : compute_continued_frac_4020 0 = 4020 := by
  simp [compute_continued_frac_4020]

/-- Constant-step recurrence `compute_continued_frac_4020 (x + 1) = compute_continued_frac_4020 x + 4020`. -/
theorem compute_continued_frac_4020_succ (x : Nat) : compute_continued_frac_4020 (x + 1) = compute_continued_frac_4020 x + 4020 := by
  dsimp [compute_continued_frac_4020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_4020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_4020 x < compute_continued_frac_4020 y := by
  dsimp [compute_continued_frac_4020]
  omega

/-- Injectivity of `compute_continued_frac_4020` on `Nat`. -/
theorem compute_continued_frac_4020_injective {x y : Nat} (h : compute_continued_frac_4020 x = compute_continued_frac_4020 y) : x = y := by
  dsimp [compute_continued_frac_4020] at h
  omega

/-- Factorization `compute_continued_frac_4020 x = 4020 * (x + 1)`. -/
theorem compute_continued_frac_4020_factor (x : Nat) : compute_continued_frac_4020 x = 4020 * (x + 1) := by
  dsimp [compute_continued_frac_4020]
  omega

/-- Divisibility: `4020` divides every value of `compute_continued_frac_4020`. -/
theorem compute_continued_frac_4020_dvd (x : Nat) : 4020 ∣ compute_continued_frac_4020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_4020]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_4020_diff (x k : Nat) : compute_continued_frac_4020 (x + k) - compute_continued_frac_4020 x = k * 4020 := by
  dsimp [compute_continued_frac_4020]
  omega

#guard compute_continued_frac_4020 0 == 4020
#guard compute_continued_frac_4020 1 == 8040
#guard compute_continued_frac_4020 2 == 12060
#eval compute_continued_frac_4020 2
