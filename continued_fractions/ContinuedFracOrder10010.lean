/-! # continued fraction approximant (order 10010)
Formal Lean 4 verification for `compute_continued_frac_10010` in rational approximation.
-/

/-- Linear recurrence model `x * 10010 + 10010` for continued fraction approximant order 10010. -/
def compute_continued_frac_10010 (x : Nat) : Nat :=
  x * 10010 + 10010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_10010_pos (x : Nat) : compute_continued_frac_10010 x > 0 := by
  dsimp [compute_continued_frac_10010]
  omega

/-- Base value at zero equals `10010`. -/
theorem compute_continued_frac_10010_zero : compute_continued_frac_10010 0 = 10010 := by
  simp [compute_continued_frac_10010]

/-- Constant-step recurrence `compute_continued_frac_10010 (x + 1) = compute_continued_frac_10010 x + 10010`. -/
theorem compute_continued_frac_10010_succ (x : Nat) : compute_continued_frac_10010 (x + 1) = compute_continued_frac_10010 x + 10010 := by
  dsimp [compute_continued_frac_10010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_10010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_10010 x < compute_continued_frac_10010 y := by
  dsimp [compute_continued_frac_10010]
  omega

/-- Injectivity of `compute_continued_frac_10010` on `Nat`. -/
theorem compute_continued_frac_10010_injective {x y : Nat} (h : compute_continued_frac_10010 x = compute_continued_frac_10010 y) : x = y := by
  dsimp [compute_continued_frac_10010] at h
  omega

/-- Factorization `compute_continued_frac_10010 x = 10010 * (x + 1)`. -/
theorem compute_continued_frac_10010_factor (x : Nat) : compute_continued_frac_10010 x = 10010 * (x + 1) := by
  dsimp [compute_continued_frac_10010]
  omega

/-- Divisibility: `10010` divides every value of `compute_continued_frac_10010`. -/
theorem compute_continued_frac_10010_dvd (x : Nat) : 10010 ∣ compute_continued_frac_10010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_10010]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_10010_diff (x k : Nat) : compute_continued_frac_10010 (x + k) - compute_continued_frac_10010 x = k * 10010 := by
  dsimp [compute_continued_frac_10010]
  omega

#guard compute_continued_frac_10010 0 == 10010
#guard compute_continued_frac_10010 1 == 20020
#guard compute_continued_frac_10010 2 == 30030
#eval compute_continued_frac_10010 2
