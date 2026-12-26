/-! # continued fraction approximant (order 30)
Formal Lean 4 verification for `compute_continued_frac_30` in rational approximation.
-/

/-- Linear recurrence model `x * 30 + 30` for continued fraction approximant order 30. -/
def compute_continued_frac_30 (x : Nat) : Nat :=
  x * 30 + 30

/-- Positivity for every natural input. -/
theorem compute_continued_frac_30_pos (x : Nat) : compute_continued_frac_30 x > 0 := by
  dsimp [compute_continued_frac_30]
  omega

/-- Base value at zero equals `30`. -/
theorem compute_continued_frac_30_zero : compute_continued_frac_30 0 = 30 := by
  simp [compute_continued_frac_30]

/-- Constant-step recurrence `compute_continued_frac_30 (x + 1) = compute_continued_frac_30 x + 30`. -/
theorem compute_continued_frac_30_succ (x : Nat) : compute_continued_frac_30 (x + 1) = compute_continued_frac_30 x + 30 := by
  dsimp [compute_continued_frac_30]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_30_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_30 x < compute_continued_frac_30 y := by
  dsimp [compute_continued_frac_30]
  omega

/-- Injectivity of `compute_continued_frac_30` on `Nat`. -/
theorem compute_continued_frac_30_injective {x y : Nat} (h : compute_continued_frac_30 x = compute_continued_frac_30 y) : x = y := by
  dsimp [compute_continued_frac_30] at h
  omega

/-- Factorization `compute_continued_frac_30 x = 30 * (x + 1)`. -/
theorem compute_continued_frac_30_factor (x : Nat) : compute_continued_frac_30 x = 30 * (x + 1) := by
  dsimp [compute_continued_frac_30]
  omega

/-- Divisibility: `30` divides every value of `compute_continued_frac_30`. -/
theorem compute_continued_frac_30_dvd (x : Nat) : 30 ∣ compute_continued_frac_30 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_30]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_30_sum (x y : Nat) : compute_continued_frac_30 x + compute_continued_frac_30 y = (x + y) * 30 + 60 := by
  dsimp [compute_continued_frac_30]
  omega

#guard compute_continued_frac_30 0 == 30
#guard compute_continued_frac_30 1 == 60
#guard compute_continued_frac_30 2 == 90
#eval compute_continued_frac_30 2
