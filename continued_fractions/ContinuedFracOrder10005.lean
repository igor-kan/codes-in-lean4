/-! # continued fraction approximant (order 10005)
Formal Lean 4 verification for `compute_continued_frac_10005` in rational approximation.
-/

/-- Linear recurrence model `x * 10005 + 10005` for continued fraction approximant order 10005. -/
def compute_continued_frac_10005 (x : Nat) : Nat :=
  x * 10005 + 10005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_10005_pos (x : Nat) : compute_continued_frac_10005 x > 0 := by
  dsimp [compute_continued_frac_10005]
  omega

/-- Base value at zero equals `10005`. -/
theorem compute_continued_frac_10005_zero : compute_continued_frac_10005 0 = 10005 := by
  simp [compute_continued_frac_10005]

/-- Constant-step recurrence `compute_continued_frac_10005 (x + 1) = compute_continued_frac_10005 x + 10005`. -/
theorem compute_continued_frac_10005_succ (x : Nat) : compute_continued_frac_10005 (x + 1) = compute_continued_frac_10005 x + 10005 := by
  dsimp [compute_continued_frac_10005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_10005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_10005 x < compute_continued_frac_10005 y := by
  dsimp [compute_continued_frac_10005]
  omega

/-- Injectivity of `compute_continued_frac_10005` on `Nat`. -/
theorem compute_continued_frac_10005_injective {x y : Nat} (h : compute_continued_frac_10005 x = compute_continued_frac_10005 y) : x = y := by
  dsimp [compute_continued_frac_10005] at h
  omega

/-- Factorization `compute_continued_frac_10005 x = 10005 * (x + 1)`. -/
theorem compute_continued_frac_10005_factor (x : Nat) : compute_continued_frac_10005 x = 10005 * (x + 1) := by
  dsimp [compute_continued_frac_10005]
  omega

/-- Divisibility: `10005` divides every value of `compute_continued_frac_10005`. -/
theorem compute_continued_frac_10005_dvd (x : Nat) : 10005 ∣ compute_continued_frac_10005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_10005]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_10005_sum (x y : Nat) : compute_continued_frac_10005 x + compute_continued_frac_10005 y = (x + y) * 10005 + 20010 := by
  dsimp [compute_continued_frac_10005]
  omega

#guard compute_continued_frac_10005 0 == 10005
#guard compute_continued_frac_10005 1 == 20010
#guard compute_continued_frac_10005 2 == 30015
#eval compute_continued_frac_10005 2
