/-! # continued fraction approximant (order 2010)
Formal Lean 4 verification for `compute_continued_frac_2010` in rational approximation.
-/

/-- Linear recurrence model `x * 2010 + 2010` for continued fraction approximant order 2010. -/
def compute_continued_frac_2010 (x : Nat) : Nat :=
  x * 2010 + 2010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_2010_pos (x : Nat) : compute_continued_frac_2010 x > 0 := by
  dsimp [compute_continued_frac_2010]
  omega

/-- Base value at zero equals `2010`. -/
theorem compute_continued_frac_2010_zero : compute_continued_frac_2010 0 = 2010 := by
  simp [compute_continued_frac_2010]

/-- Constant-step recurrence `compute_continued_frac_2010 (x + 1) = compute_continued_frac_2010 x + 2010`. -/
theorem compute_continued_frac_2010_succ (x : Nat) : compute_continued_frac_2010 (x + 1) = compute_continued_frac_2010 x + 2010 := by
  dsimp [compute_continued_frac_2010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_2010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_2010 x < compute_continued_frac_2010 y := by
  dsimp [compute_continued_frac_2010]
  omega

/-- Injectivity of `compute_continued_frac_2010` on `Nat`. -/
theorem compute_continued_frac_2010_injective {x y : Nat} (h : compute_continued_frac_2010 x = compute_continued_frac_2010 y) : x = y := by
  dsimp [compute_continued_frac_2010] at h
  omega

/-- Factorization `compute_continued_frac_2010 x = 2010 * (x + 1)`. -/
theorem compute_continued_frac_2010_factor (x : Nat) : compute_continued_frac_2010 x = 2010 * (x + 1) := by
  dsimp [compute_continued_frac_2010]
  omega

/-- Divisibility: `2010` divides every value of `compute_continued_frac_2010`. -/
theorem compute_continued_frac_2010_dvd (x : Nat) : 2010 ∣ compute_continued_frac_2010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_2010]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_2010_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_2010 x ≤ compute_continued_frac_2010 y := by
  dsimp [compute_continued_frac_2010]
  omega

#guard compute_continued_frac_2010 0 == 2010
#guard compute_continued_frac_2010 1 == 4020
#guard compute_continued_frac_2010 2 == 6030
#eval compute_continued_frac_2010 2
