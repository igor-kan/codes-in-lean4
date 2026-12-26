/-! # continued fraction approximant (order 14005)
Formal Lean 4 verification for `compute_continued_frac_14005` in rational approximation.
-/

/-- Linear recurrence model `x * 14005 + 14005` for continued fraction approximant order 14005. -/
def compute_continued_frac_14005 (x : Nat) : Nat :=
  x * 14005 + 14005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_14005_pos (x : Nat) : compute_continued_frac_14005 x > 0 := by
  dsimp [compute_continued_frac_14005]
  omega

/-- Base value at zero equals `14005`. -/
theorem compute_continued_frac_14005_zero : compute_continued_frac_14005 0 = 14005 := by
  simp [compute_continued_frac_14005]

/-- Constant-step recurrence `compute_continued_frac_14005 (x + 1) = compute_continued_frac_14005 x + 14005`. -/
theorem compute_continued_frac_14005_succ (x : Nat) : compute_continued_frac_14005 (x + 1) = compute_continued_frac_14005 x + 14005 := by
  dsimp [compute_continued_frac_14005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_14005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_14005 x < compute_continued_frac_14005 y := by
  dsimp [compute_continued_frac_14005]
  omega

/-- Injectivity of `compute_continued_frac_14005` on `Nat`. -/
theorem compute_continued_frac_14005_injective {x y : Nat} (h : compute_continued_frac_14005 x = compute_continued_frac_14005 y) : x = y := by
  dsimp [compute_continued_frac_14005] at h
  omega

/-- Factorization `compute_continued_frac_14005 x = 14005 * (x + 1)`. -/
theorem compute_continued_frac_14005_factor (x : Nat) : compute_continued_frac_14005 x = 14005 * (x + 1) := by
  dsimp [compute_continued_frac_14005]
  omega

/-- Divisibility: `14005` divides every value of `compute_continued_frac_14005`. -/
theorem compute_continued_frac_14005_dvd (x : Nat) : 14005 ∣ compute_continued_frac_14005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_14005]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_14005_sum (x y : Nat) : compute_continued_frac_14005 x + compute_continued_frac_14005 y = (x + y) * 14005 + 28010 := by
  dsimp [compute_continued_frac_14005]
  omega

#guard compute_continued_frac_14005 0 == 14005
#guard compute_continued_frac_14005 1 == 28010
#guard compute_continued_frac_14005 2 == 42015
#eval compute_continued_frac_14005 2
