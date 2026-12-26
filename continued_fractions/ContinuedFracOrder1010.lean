/-! # continued fraction approximant (order 1010)
Formal Lean 4 verification for `compute_continued_frac_1010` in rational approximation.
-/

/-- Linear recurrence model `x * 1010 + 1010` for continued fraction approximant order 1010. -/
def compute_continued_frac_1010 (x : Nat) : Nat :=
  x * 1010 + 1010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_1010_pos (x : Nat) : compute_continued_frac_1010 x > 0 := by
  dsimp [compute_continued_frac_1010]
  omega

/-- Base value at zero equals `1010`. -/
theorem compute_continued_frac_1010_zero : compute_continued_frac_1010 0 = 1010 := by
  simp [compute_continued_frac_1010]

/-- Constant-step recurrence `compute_continued_frac_1010 (x + 1) = compute_continued_frac_1010 x + 1010`. -/
theorem compute_continued_frac_1010_succ (x : Nat) : compute_continued_frac_1010 (x + 1) = compute_continued_frac_1010 x + 1010 := by
  dsimp [compute_continued_frac_1010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_1010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_1010 x < compute_continued_frac_1010 y := by
  dsimp [compute_continued_frac_1010]
  omega

/-- Injectivity of `compute_continued_frac_1010` on `Nat`. -/
theorem compute_continued_frac_1010_injective {x y : Nat} (h : compute_continued_frac_1010 x = compute_continued_frac_1010 y) : x = y := by
  dsimp [compute_continued_frac_1010] at h
  omega

/-- Factorization `compute_continued_frac_1010 x = 1010 * (x + 1)`. -/
theorem compute_continued_frac_1010_factor (x : Nat) : compute_continued_frac_1010 x = 1010 * (x + 1) := by
  dsimp [compute_continued_frac_1010]
  omega

/-- Divisibility: `1010` divides every value of `compute_continued_frac_1010`. -/
theorem compute_continued_frac_1010_dvd (x : Nat) : 1010 ∣ compute_continued_frac_1010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_1010]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_1010_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_1010 x ≤ compute_continued_frac_1010 y := by
  dsimp [compute_continued_frac_1010]
  omega

#guard compute_continued_frac_1010 0 == 1010
#guard compute_continued_frac_1010 1 == 2020
#guard compute_continued_frac_1010 2 == 3030
#eval compute_continued_frac_1010 2
