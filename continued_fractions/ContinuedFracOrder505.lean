/-! # continued fraction approximant (order 505)
Formal Lean 4 verification for `compute_continued_frac_505` in rational approximation.
-/

/-- Linear recurrence model `x * 505 + 505` for continued fraction approximant order 505. -/
def compute_continued_frac_505 (x : Nat) : Nat :=
  x * 505 + 505

/-- Positivity for every natural input. -/
theorem compute_continued_frac_505_pos (x : Nat) : compute_continued_frac_505 x > 0 := by
  dsimp [compute_continued_frac_505]
  omega

/-- Base value at zero equals `505`. -/
theorem compute_continued_frac_505_zero : compute_continued_frac_505 0 = 505 := by
  simp [compute_continued_frac_505]

/-- Constant-step recurrence `compute_continued_frac_505 (x + 1) = compute_continued_frac_505 x + 505`. -/
theorem compute_continued_frac_505_succ (x : Nat) : compute_continued_frac_505 (x + 1) = compute_continued_frac_505 x + 505 := by
  dsimp [compute_continued_frac_505]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_505_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_505 x < compute_continued_frac_505 y := by
  dsimp [compute_continued_frac_505]
  omega

/-- Injectivity of `compute_continued_frac_505` on `Nat`. -/
theorem compute_continued_frac_505_injective {x y : Nat} (h : compute_continued_frac_505 x = compute_continued_frac_505 y) : x = y := by
  dsimp [compute_continued_frac_505] at h
  omega

/-- Factorization `compute_continued_frac_505 x = 505 * (x + 1)`. -/
theorem compute_continued_frac_505_factor (x : Nat) : compute_continued_frac_505 x = 505 * (x + 1) := by
  dsimp [compute_continued_frac_505]
  omega

/-- Divisibility: `505` divides every value of `compute_continued_frac_505`. -/
theorem compute_continued_frac_505_dvd (x : Nat) : 505 ∣ compute_continued_frac_505 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_505]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_505_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_505 x ≤ compute_continued_frac_505 y := by
  dsimp [compute_continued_frac_505]
  omega

#guard compute_continued_frac_505 0 == 505
#guard compute_continued_frac_505 1 == 1010
#guard compute_continued_frac_505 2 == 1515
#eval compute_continued_frac_505 2
