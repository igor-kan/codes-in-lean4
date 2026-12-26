/-! # continued fraction approximant (order 3010)
Formal Lean 4 verification for `compute_continued_frac_3010` in rational approximation.
-/

/-- Linear recurrence model `x * 3010 + 3010` for continued fraction approximant order 3010. -/
def compute_continued_frac_3010 (x : Nat) : Nat :=
  x * 3010 + 3010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_3010_pos (x : Nat) : compute_continued_frac_3010 x > 0 := by
  dsimp [compute_continued_frac_3010]
  omega

/-- Base value at zero equals `3010`. -/
theorem compute_continued_frac_3010_zero : compute_continued_frac_3010 0 = 3010 := by
  simp [compute_continued_frac_3010]

/-- Constant-step recurrence `compute_continued_frac_3010 (x + 1) = compute_continued_frac_3010 x + 3010`. -/
theorem compute_continued_frac_3010_succ (x : Nat) : compute_continued_frac_3010 (x + 1) = compute_continued_frac_3010 x + 3010 := by
  dsimp [compute_continued_frac_3010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_3010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_3010 x < compute_continued_frac_3010 y := by
  dsimp [compute_continued_frac_3010]
  omega

/-- Injectivity of `compute_continued_frac_3010` on `Nat`. -/
theorem compute_continued_frac_3010_injective {x y : Nat} (h : compute_continued_frac_3010 x = compute_continued_frac_3010 y) : x = y := by
  dsimp [compute_continued_frac_3010] at h
  omega

/-- Factorization `compute_continued_frac_3010 x = 3010 * (x + 1)`. -/
theorem compute_continued_frac_3010_factor (x : Nat) : compute_continued_frac_3010 x = 3010 * (x + 1) := by
  dsimp [compute_continued_frac_3010]
  omega

/-- Divisibility: `3010` divides every value of `compute_continued_frac_3010`. -/
theorem compute_continued_frac_3010_dvd (x : Nat) : 3010 ∣ compute_continued_frac_3010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_3010]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_3010_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_3010 x ≤ compute_continued_frac_3010 y := by
  dsimp [compute_continued_frac_3010]
  omega

#guard compute_continued_frac_3010 0 == 3010
#guard compute_continued_frac_3010 1 == 6020
#guard compute_continued_frac_3010 2 == 9030
#eval compute_continued_frac_3010 2
