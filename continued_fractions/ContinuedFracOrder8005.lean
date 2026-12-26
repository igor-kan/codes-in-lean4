/-! # continued fraction approximant (order 8005)
Formal Lean 4 verification for `compute_continued_frac_8005` in rational approximation.
-/

/-- Linear recurrence model `x * 8005 + 8005` for continued fraction approximant order 8005. -/
def compute_continued_frac_8005 (x : Nat) : Nat :=
  x * 8005 + 8005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_8005_pos (x : Nat) : compute_continued_frac_8005 x > 0 := by
  dsimp [compute_continued_frac_8005]
  omega

/-- Base value at zero equals `8005`. -/
theorem compute_continued_frac_8005_zero : compute_continued_frac_8005 0 = 8005 := by
  simp [compute_continued_frac_8005]

/-- Constant-step recurrence `compute_continued_frac_8005 (x + 1) = compute_continued_frac_8005 x + 8005`. -/
theorem compute_continued_frac_8005_succ (x : Nat) : compute_continued_frac_8005 (x + 1) = compute_continued_frac_8005 x + 8005 := by
  dsimp [compute_continued_frac_8005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_8005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_8005 x < compute_continued_frac_8005 y := by
  dsimp [compute_continued_frac_8005]
  omega

/-- Injectivity of `compute_continued_frac_8005` on `Nat`. -/
theorem compute_continued_frac_8005_injective {x y : Nat} (h : compute_continued_frac_8005 x = compute_continued_frac_8005 y) : x = y := by
  dsimp [compute_continued_frac_8005] at h
  omega

/-- Factorization `compute_continued_frac_8005 x = 8005 * (x + 1)`. -/
theorem compute_continued_frac_8005_factor (x : Nat) : compute_continued_frac_8005 x = 8005 * (x + 1) := by
  dsimp [compute_continued_frac_8005]
  omega

/-- Divisibility: `8005` divides every value of `compute_continued_frac_8005`. -/
theorem compute_continued_frac_8005_dvd (x : Nat) : 8005 ∣ compute_continued_frac_8005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_8005]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_8005_sum (x y : Nat) : compute_continued_frac_8005 x + compute_continued_frac_8005 y = (x + y) * 8005 + 16010 := by
  dsimp [compute_continued_frac_8005]
  omega

#guard compute_continued_frac_8005 0 == 8005
#guard compute_continued_frac_8005 1 == 16010
#guard compute_continued_frac_8005 2 == 24015
#eval compute_continued_frac_8005 2
