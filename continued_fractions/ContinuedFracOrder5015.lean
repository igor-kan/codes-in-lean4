/-! # continued fraction approximant (order 5015)
Formal Lean 4 verification for `compute_continued_frac_5015` in rational approximation.
-/

/-- Linear recurrence model `x * 5015 + 5015` for continued fraction approximant order 5015. -/
def compute_continued_frac_5015 (x : Nat) : Nat :=
  x * 5015 + 5015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5015_pos (x : Nat) : compute_continued_frac_5015 x > 0 := by
  dsimp [compute_continued_frac_5015]
  omega

/-- Base value at zero equals `5015`. -/
theorem compute_continued_frac_5015_zero : compute_continued_frac_5015 0 = 5015 := by
  simp [compute_continued_frac_5015]

/-- Constant-step recurrence `compute_continued_frac_5015 (x + 1) = compute_continued_frac_5015 x + 5015`. -/
theorem compute_continued_frac_5015_succ (x : Nat) : compute_continued_frac_5015 (x + 1) = compute_continued_frac_5015 x + 5015 := by
  dsimp [compute_continued_frac_5015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5015 x < compute_continued_frac_5015 y := by
  dsimp [compute_continued_frac_5015]
  omega

/-- Injectivity of `compute_continued_frac_5015` on `Nat`. -/
theorem compute_continued_frac_5015_injective {x y : Nat} (h : compute_continued_frac_5015 x = compute_continued_frac_5015 y) : x = y := by
  dsimp [compute_continued_frac_5015] at h
  omega

/-- Factorization `compute_continued_frac_5015 x = 5015 * (x + 1)`. -/
theorem compute_continued_frac_5015_factor (x : Nat) : compute_continued_frac_5015 x = 5015 * (x + 1) := by
  dsimp [compute_continued_frac_5015]
  omega

/-- Divisibility: `5015` divides every value of `compute_continued_frac_5015`. -/
theorem compute_continued_frac_5015_dvd (x : Nat) : 5015 ∣ compute_continued_frac_5015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5015]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_5015_diff (x k : Nat) : compute_continued_frac_5015 (x + k) - compute_continued_frac_5015 x = k * 5015 := by
  dsimp [compute_continued_frac_5015]
  omega

#guard compute_continued_frac_5015 0 == 5015
#guard compute_continued_frac_5015 1 == 10030
#guard compute_continued_frac_5015 2 == 15045
#eval compute_continued_frac_5015 2
