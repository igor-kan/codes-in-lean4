/-! # continued fraction approximant (order 20)
Formal Lean 4 verification for `compute_continued_frac_20` in rational approximation.
-/

/-- Linear recurrence model `x * 20 + 20` for continued fraction approximant order 20. -/
def compute_continued_frac_20 (x : Nat) : Nat :=
  x * 20 + 20

/-- Positivity for every natural input. -/
theorem compute_continued_frac_20_pos (x : Nat) : compute_continued_frac_20 x > 0 := by
  dsimp [compute_continued_frac_20]
  omega

/-- Base value at zero equals `20`. -/
theorem compute_continued_frac_20_zero : compute_continued_frac_20 0 = 20 := by
  simp [compute_continued_frac_20]

/-- Constant-step recurrence `compute_continued_frac_20 (x + 1) = compute_continued_frac_20 x + 20`. -/
theorem compute_continued_frac_20_succ (x : Nat) : compute_continued_frac_20 (x + 1) = compute_continued_frac_20 x + 20 := by
  dsimp [compute_continued_frac_20]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_20_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_20 x < compute_continued_frac_20 y := by
  dsimp [compute_continued_frac_20]
  omega

/-- Injectivity of `compute_continued_frac_20` on `Nat`. -/
theorem compute_continued_frac_20_injective {x y : Nat} (h : compute_continued_frac_20 x = compute_continued_frac_20 y) : x = y := by
  dsimp [compute_continued_frac_20] at h
  omega

/-- Factorization `compute_continued_frac_20 x = 20 * (x + 1)`. -/
theorem compute_continued_frac_20_factor (x : Nat) : compute_continued_frac_20 x = 20 * (x + 1) := by
  dsimp [compute_continued_frac_20]
  omega

/-- Divisibility: `20` divides every value of `compute_continued_frac_20`. -/
theorem compute_continued_frac_20_dvd (x : Nat) : 20 ∣ compute_continued_frac_20 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_20]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_20_sum (x y : Nat) : compute_continued_frac_20 x + compute_continued_frac_20 y = (x + y) * 20 + 40 := by
  dsimp [compute_continued_frac_20]
  omega

#guard compute_continued_frac_20 0 == 20
#guard compute_continued_frac_20 1 == 40
#guard compute_continued_frac_20 2 == 60
#eval compute_continued_frac_20 2
