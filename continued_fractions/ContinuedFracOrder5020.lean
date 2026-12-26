/-! # continued fraction approximant (order 5020)
Formal Lean 4 verification for `compute_continued_frac_5020` in rational approximation.
-/

/-- Linear recurrence model `x * 5020 + 5020` for continued fraction approximant order 5020. -/
def compute_continued_frac_5020 (x : Nat) : Nat :=
  x * 5020 + 5020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5020_pos (x : Nat) : compute_continued_frac_5020 x > 0 := by
  dsimp [compute_continued_frac_5020]
  omega

/-- Base value at zero equals `5020`. -/
theorem compute_continued_frac_5020_zero : compute_continued_frac_5020 0 = 5020 := by
  simp [compute_continued_frac_5020]

/-- Constant-step recurrence `compute_continued_frac_5020 (x + 1) = compute_continued_frac_5020 x + 5020`. -/
theorem compute_continued_frac_5020_succ (x : Nat) : compute_continued_frac_5020 (x + 1) = compute_continued_frac_5020 x + 5020 := by
  dsimp [compute_continued_frac_5020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5020 x < compute_continued_frac_5020 y := by
  dsimp [compute_continued_frac_5020]
  omega

/-- Injectivity of `compute_continued_frac_5020` on `Nat`. -/
theorem compute_continued_frac_5020_injective {x y : Nat} (h : compute_continued_frac_5020 x = compute_continued_frac_5020 y) : x = y := by
  dsimp [compute_continued_frac_5020] at h
  omega

/-- Factorization `compute_continued_frac_5020 x = 5020 * (x + 1)`. -/
theorem compute_continued_frac_5020_factor (x : Nat) : compute_continued_frac_5020 x = 5020 * (x + 1) := by
  dsimp [compute_continued_frac_5020]
  omega

/-- Divisibility: `5020` divides every value of `compute_continued_frac_5020`. -/
theorem compute_continued_frac_5020_dvd (x : Nat) : 5020 ∣ compute_continued_frac_5020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5020]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_5020_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_5020 x ≤ compute_continued_frac_5020 y := by
  dsimp [compute_continued_frac_5020]
  omega

#guard compute_continued_frac_5020 0 == 5020
#guard compute_continued_frac_5020 1 == 10040
#guard compute_continued_frac_5020 2 == 15060
#eval compute_continued_frac_5020 2
