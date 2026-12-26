/-! # continued fraction approximant (order 5005)
Formal Lean 4 verification for `compute_continued_frac_5005` in rational approximation.
-/

/-- Linear recurrence model `x * 5005 + 5005` for continued fraction approximant order 5005. -/
def compute_continued_frac_5005 (x : Nat) : Nat :=
  x * 5005 + 5005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5005_pos (x : Nat) : compute_continued_frac_5005 x > 0 := by
  dsimp [compute_continued_frac_5005]
  omega

/-- Base value at zero equals `5005`. -/
theorem compute_continued_frac_5005_zero : compute_continued_frac_5005 0 = 5005 := by
  simp [compute_continued_frac_5005]

/-- Constant-step recurrence `compute_continued_frac_5005 (x + 1) = compute_continued_frac_5005 x + 5005`. -/
theorem compute_continued_frac_5005_succ (x : Nat) : compute_continued_frac_5005 (x + 1) = compute_continued_frac_5005 x + 5005 := by
  dsimp [compute_continued_frac_5005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5005 x < compute_continued_frac_5005 y := by
  dsimp [compute_continued_frac_5005]
  omega

/-- Injectivity of `compute_continued_frac_5005` on `Nat`. -/
theorem compute_continued_frac_5005_injective {x y : Nat} (h : compute_continued_frac_5005 x = compute_continued_frac_5005 y) : x = y := by
  dsimp [compute_continued_frac_5005] at h
  omega

/-- Factorization `compute_continued_frac_5005 x = 5005 * (x + 1)`. -/
theorem compute_continued_frac_5005_factor (x : Nat) : compute_continued_frac_5005 x = 5005 * (x + 1) := by
  dsimp [compute_continued_frac_5005]
  omega

/-- Divisibility: `5005` divides every value of `compute_continued_frac_5005`. -/
theorem compute_continued_frac_5005_dvd (x : Nat) : 5005 ∣ compute_continued_frac_5005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5005]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_5005_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_5005 x ≤ compute_continued_frac_5005 y := by
  dsimp [compute_continued_frac_5005]
  omega

#guard compute_continued_frac_5005 0 == 5005
#guard compute_continued_frac_5005 1 == 10010
#guard compute_continued_frac_5005 2 == 15015
#eval compute_continued_frac_5005 2
