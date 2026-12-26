/-! # continued fraction approximant (order 25)
Formal Lean 4 verification for `compute_continued_frac_25` in rational approximation.
-/

/-- Linear recurrence model `x * 25 + 25` for continued fraction approximant order 25. -/
def compute_continued_frac_25 (x : Nat) : Nat :=
  x * 25 + 25

/-- Positivity for every natural input. -/
theorem compute_continued_frac_25_pos (x : Nat) : compute_continued_frac_25 x > 0 := by
  dsimp [compute_continued_frac_25]
  omega

/-- Base value at zero equals `25`. -/
theorem compute_continued_frac_25_zero : compute_continued_frac_25 0 = 25 := by
  simp [compute_continued_frac_25]

/-- Constant-step recurrence `compute_continued_frac_25 (x + 1) = compute_continued_frac_25 x + 25`. -/
theorem compute_continued_frac_25_succ (x : Nat) : compute_continued_frac_25 (x + 1) = compute_continued_frac_25 x + 25 := by
  dsimp [compute_continued_frac_25]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_25_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_25 x < compute_continued_frac_25 y := by
  dsimp [compute_continued_frac_25]
  omega

/-- Injectivity of `compute_continued_frac_25` on `Nat`. -/
theorem compute_continued_frac_25_injective {x y : Nat} (h : compute_continued_frac_25 x = compute_continued_frac_25 y) : x = y := by
  dsimp [compute_continued_frac_25] at h
  omega

/-- Factorization `compute_continued_frac_25 x = 25 * (x + 1)`. -/
theorem compute_continued_frac_25_factor (x : Nat) : compute_continued_frac_25 x = 25 * (x + 1) := by
  dsimp [compute_continued_frac_25]
  omega

/-- Divisibility: `25` divides every value of `compute_continued_frac_25`. -/
theorem compute_continued_frac_25_dvd (x : Nat) : 25 ∣ compute_continued_frac_25 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_25]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_25_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_25 x ≤ compute_continued_frac_25 y := by
  dsimp [compute_continued_frac_25]
  omega

#guard compute_continued_frac_25 0 == 25
#guard compute_continued_frac_25 1 == 50
#guard compute_continued_frac_25 2 == 75
#eval compute_continued_frac_25 2
