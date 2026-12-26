/-! # continued fraction approximant (order 12015)
Formal Lean 4 verification for `compute_continued_frac_12015` in rational approximation.
-/

/-- Linear recurrence model `x * 12015 + 12015` for continued fraction approximant order 12015. -/
def compute_continued_frac_12015 (x : Nat) : Nat :=
  x * 12015 + 12015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_12015_pos (x : Nat) : compute_continued_frac_12015 x > 0 := by
  dsimp [compute_continued_frac_12015]
  omega

/-- Base value at zero equals `12015`. -/
theorem compute_continued_frac_12015_zero : compute_continued_frac_12015 0 = 12015 := by
  simp [compute_continued_frac_12015]

/-- Constant-step recurrence `compute_continued_frac_12015 (x + 1) = compute_continued_frac_12015 x + 12015`. -/
theorem compute_continued_frac_12015_succ (x : Nat) : compute_continued_frac_12015 (x + 1) = compute_continued_frac_12015 x + 12015 := by
  dsimp [compute_continued_frac_12015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_12015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_12015 x < compute_continued_frac_12015 y := by
  dsimp [compute_continued_frac_12015]
  omega

/-- Injectivity of `compute_continued_frac_12015` on `Nat`. -/
theorem compute_continued_frac_12015_injective {x y : Nat} (h : compute_continued_frac_12015 x = compute_continued_frac_12015 y) : x = y := by
  dsimp [compute_continued_frac_12015] at h
  omega

/-- Factorization `compute_continued_frac_12015 x = 12015 * (x + 1)`. -/
theorem compute_continued_frac_12015_factor (x : Nat) : compute_continued_frac_12015 x = 12015 * (x + 1) := by
  dsimp [compute_continued_frac_12015]
  omega

/-- Divisibility: `12015` divides every value of `compute_continued_frac_12015`. -/
theorem compute_continued_frac_12015_dvd (x : Nat) : 12015 ∣ compute_continued_frac_12015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_12015]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_12015_diff (x k : Nat) : compute_continued_frac_12015 (x + k) - compute_continued_frac_12015 x = k * 12015 := by
  dsimp [compute_continued_frac_12015]
  omega

#guard compute_continued_frac_12015 0 == 12015
#guard compute_continued_frac_12015 1 == 24030
#guard compute_continued_frac_12015 2 == 36045
#eval compute_continued_frac_12015 2
