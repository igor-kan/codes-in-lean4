/-! # continued fraction approximant (order 4010)
Formal Lean 4 verification for `compute_continued_frac_4010` in rational approximation.
-/

/-- Linear recurrence model `x * 4010 + 4010` for continued fraction approximant order 4010. -/
def compute_continued_frac_4010 (x : Nat) : Nat :=
  x * 4010 + 4010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_4010_pos (x : Nat) : compute_continued_frac_4010 x > 0 := by
  dsimp [compute_continued_frac_4010]
  omega

/-- Base value at zero equals `4010`. -/
theorem compute_continued_frac_4010_zero : compute_continued_frac_4010 0 = 4010 := by
  simp [compute_continued_frac_4010]

/-- Constant-step recurrence `compute_continued_frac_4010 (x + 1) = compute_continued_frac_4010 x + 4010`. -/
theorem compute_continued_frac_4010_succ (x : Nat) : compute_continued_frac_4010 (x + 1) = compute_continued_frac_4010 x + 4010 := by
  dsimp [compute_continued_frac_4010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_4010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_4010 x < compute_continued_frac_4010 y := by
  dsimp [compute_continued_frac_4010]
  omega

/-- Injectivity of `compute_continued_frac_4010` on `Nat`. -/
theorem compute_continued_frac_4010_injective {x y : Nat} (h : compute_continued_frac_4010 x = compute_continued_frac_4010 y) : x = y := by
  dsimp [compute_continued_frac_4010] at h
  omega

/-- Factorization `compute_continued_frac_4010 x = 4010 * (x + 1)`. -/
theorem compute_continued_frac_4010_factor (x : Nat) : compute_continued_frac_4010 x = 4010 * (x + 1) := by
  dsimp [compute_continued_frac_4010]
  omega

/-- Divisibility: `4010` divides every value of `compute_continued_frac_4010`. -/
theorem compute_continued_frac_4010_dvd (x : Nat) : 4010 ∣ compute_continued_frac_4010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_4010]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_4010_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_4010 x ≤ compute_continued_frac_4010 y := by
  dsimp [compute_continued_frac_4010]
  omega

#guard compute_continued_frac_4010 0 == 4010
#guard compute_continued_frac_4010 1 == 8020
#guard compute_continued_frac_4010 2 == 12030
#eval compute_continued_frac_4010 2
