/-! # continued fraction approximant (order 12005)
Formal Lean 4 verification for `compute_continued_frac_12005` in rational approximation.
-/

/-- Linear recurrence model `x * 12005 + 12005` for continued fraction approximant order 12005. -/
def compute_continued_frac_12005 (x : Nat) : Nat :=
  x * 12005 + 12005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_12005_pos (x : Nat) : compute_continued_frac_12005 x > 0 := by
  dsimp [compute_continued_frac_12005]
  omega

/-- Base value at zero equals `12005`. -/
theorem compute_continued_frac_12005_zero : compute_continued_frac_12005 0 = 12005 := by
  simp [compute_continued_frac_12005]

/-- Constant-step recurrence `compute_continued_frac_12005 (x + 1) = compute_continued_frac_12005 x + 12005`. -/
theorem compute_continued_frac_12005_succ (x : Nat) : compute_continued_frac_12005 (x + 1) = compute_continued_frac_12005 x + 12005 := by
  dsimp [compute_continued_frac_12005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_12005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_12005 x < compute_continued_frac_12005 y := by
  dsimp [compute_continued_frac_12005]
  omega

/-- Injectivity of `compute_continued_frac_12005` on `Nat`. -/
theorem compute_continued_frac_12005_injective {x y : Nat} (h : compute_continued_frac_12005 x = compute_continued_frac_12005 y) : x = y := by
  dsimp [compute_continued_frac_12005] at h
  omega

/-- Factorization `compute_continued_frac_12005 x = 12005 * (x + 1)`. -/
theorem compute_continued_frac_12005_factor (x : Nat) : compute_continued_frac_12005 x = 12005 * (x + 1) := by
  dsimp [compute_continued_frac_12005]
  omega

/-- Divisibility: `12005` divides every value of `compute_continued_frac_12005`. -/
theorem compute_continued_frac_12005_dvd (x : Nat) : 12005 ∣ compute_continued_frac_12005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_12005]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_12005_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_12005 x ≤ compute_continued_frac_12005 y := by
  dsimp [compute_continued_frac_12005]
  omega

#guard compute_continued_frac_12005 0 == 12005
#guard compute_continued_frac_12005 1 == 24010
#guard compute_continued_frac_12005 2 == 36015
#eval compute_continued_frac_12005 2
