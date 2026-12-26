/-! # continued fraction approximant (order 8010)
Formal Lean 4 verification for `compute_continued_frac_8010` in rational approximation.
-/

/-- Linear recurrence model `x * 8010 + 8010` for continued fraction approximant order 8010. -/
def compute_continued_frac_8010 (x : Nat) : Nat :=
  x * 8010 + 8010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_8010_pos (x : Nat) : compute_continued_frac_8010 x > 0 := by
  dsimp [compute_continued_frac_8010]
  omega

/-- Base value at zero equals `8010`. -/
theorem compute_continued_frac_8010_zero : compute_continued_frac_8010 0 = 8010 := by
  simp [compute_continued_frac_8010]

/-- Constant-step recurrence `compute_continued_frac_8010 (x + 1) = compute_continued_frac_8010 x + 8010`. -/
theorem compute_continued_frac_8010_succ (x : Nat) : compute_continued_frac_8010 (x + 1) = compute_continued_frac_8010 x + 8010 := by
  dsimp [compute_continued_frac_8010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_8010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_8010 x < compute_continued_frac_8010 y := by
  dsimp [compute_continued_frac_8010]
  omega

/-- Injectivity of `compute_continued_frac_8010` on `Nat`. -/
theorem compute_continued_frac_8010_injective {x y : Nat} (h : compute_continued_frac_8010 x = compute_continued_frac_8010 y) : x = y := by
  dsimp [compute_continued_frac_8010] at h
  omega

/-- Factorization `compute_continued_frac_8010 x = 8010 * (x + 1)`. -/
theorem compute_continued_frac_8010_factor (x : Nat) : compute_continued_frac_8010 x = 8010 * (x + 1) := by
  dsimp [compute_continued_frac_8010]
  omega

/-- Divisibility: `8010` divides every value of `compute_continued_frac_8010`. -/
theorem compute_continued_frac_8010_dvd (x : Nat) : 8010 ∣ compute_continued_frac_8010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_8010]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_8010_diff (x k : Nat) : compute_continued_frac_8010 (x + k) - compute_continued_frac_8010 x = k * 8010 := by
  dsimp [compute_continued_frac_8010]
  omega

#guard compute_continued_frac_8010 0 == 8010
#guard compute_continued_frac_8010 1 == 16020
#guard compute_continued_frac_8010 2 == 24030
#eval compute_continued_frac_8010 2
