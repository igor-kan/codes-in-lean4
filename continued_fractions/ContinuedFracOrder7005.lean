/-! # continued fraction approximant (order 7005)
Formal Lean 4 verification for `compute_continued_frac_7005` in rational approximation.
-/

/-- Linear recurrence model `x * 7005 + 7005` for continued fraction approximant order 7005. -/
def compute_continued_frac_7005 (x : Nat) : Nat :=
  x * 7005 + 7005

/-- Positivity for every natural input. -/
theorem compute_continued_frac_7005_pos (x : Nat) : compute_continued_frac_7005 x > 0 := by
  dsimp [compute_continued_frac_7005]
  omega

/-- Base value at zero equals `7005`. -/
theorem compute_continued_frac_7005_zero : compute_continued_frac_7005 0 = 7005 := by
  simp [compute_continued_frac_7005]

/-- Constant-step recurrence `compute_continued_frac_7005 (x + 1) = compute_continued_frac_7005 x + 7005`. -/
theorem compute_continued_frac_7005_succ (x : Nat) : compute_continued_frac_7005 (x + 1) = compute_continued_frac_7005 x + 7005 := by
  dsimp [compute_continued_frac_7005]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_7005_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_7005 x < compute_continued_frac_7005 y := by
  dsimp [compute_continued_frac_7005]
  omega

/-- Injectivity of `compute_continued_frac_7005` on `Nat`. -/
theorem compute_continued_frac_7005_injective {x y : Nat} (h : compute_continued_frac_7005 x = compute_continued_frac_7005 y) : x = y := by
  dsimp [compute_continued_frac_7005] at h
  omega

/-- Factorization `compute_continued_frac_7005 x = 7005 * (x + 1)`. -/
theorem compute_continued_frac_7005_factor (x : Nat) : compute_continued_frac_7005 x = 7005 * (x + 1) := by
  dsimp [compute_continued_frac_7005]
  omega

/-- Divisibility: `7005` divides every value of `compute_continued_frac_7005`. -/
theorem compute_continued_frac_7005_dvd (x : Nat) : 7005 ∣ compute_continued_frac_7005 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_7005]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_7005_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_7005 x ≤ compute_continued_frac_7005 y := by
  dsimp [compute_continued_frac_7005]
  omega

#guard compute_continued_frac_7005 0 == 7005
#guard compute_continued_frac_7005 1 == 14010
#guard compute_continued_frac_7005 2 == 21015
#eval compute_continued_frac_7005 2
