/-! # continued fraction approximant (order 5)
Formal Lean 4 verification for `compute_continued_frac_5` in rational approximation.
-/

/-- Linear recurrence model `x * 5 + 5` for continued fraction approximant order 5. -/
def compute_continued_frac_5 (x : Nat) : Nat :=
  x * 5 + 5

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5_pos (x : Nat) : compute_continued_frac_5 x > 0 := by
  dsimp [compute_continued_frac_5]
  omega

/-- Base value at zero equals `5`. -/
theorem compute_continued_frac_5_zero : compute_continued_frac_5 0 = 5 := by
  simp [compute_continued_frac_5]

/-- Constant-step recurrence `compute_continued_frac_5 (x + 1) = compute_continued_frac_5 x + 5`. -/
theorem compute_continued_frac_5_succ (x : Nat) : compute_continued_frac_5 (x + 1) = compute_continued_frac_5 x + 5 := by
  dsimp [compute_continued_frac_5]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5 x < compute_continued_frac_5 y := by
  dsimp [compute_continued_frac_5]
  omega

/-- Injectivity of `compute_continued_frac_5` on `Nat`. -/
theorem compute_continued_frac_5_injective {x y : Nat} (h : compute_continued_frac_5 x = compute_continued_frac_5 y) : x = y := by
  dsimp [compute_continued_frac_5] at h
  omega

/-- Factorization `compute_continued_frac_5 x = 5 * (x + 1)`. -/
theorem compute_continued_frac_5_factor (x : Nat) : compute_continued_frac_5 x = 5 * (x + 1) := by
  dsimp [compute_continued_frac_5]
  omega

/-- Divisibility: `5` divides every value of `compute_continued_frac_5`. -/
theorem compute_continued_frac_5_dvd (x : Nat) : 5 ∣ compute_continued_frac_5 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_5_diff (x k : Nat) : compute_continued_frac_5 (x + k) - compute_continued_frac_5 x = k * 5 := by
  dsimp [compute_continued_frac_5]
  omega

#guard compute_continued_frac_5 0 == 5
#guard compute_continued_frac_5 1 == 10
#guard compute_continued_frac_5 2 == 15
#eval compute_continued_frac_5 2
