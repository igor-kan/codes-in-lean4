/-! # continued fraction approximant (order 9020)
Formal Lean 4 verification for `compute_continued_frac_9020` in rational approximation.
-/

/-- Linear recurrence model `x * 9020 + 9020` for continued fraction approximant order 9020. -/
def compute_continued_frac_9020 (x : Nat) : Nat :=
  x * 9020 + 9020

/-- Positivity for every natural input. -/
theorem compute_continued_frac_9020_pos (x : Nat) : compute_continued_frac_9020 x > 0 := by
  dsimp [compute_continued_frac_9020]
  omega

/-- Base value at zero equals `9020`. -/
theorem compute_continued_frac_9020_zero : compute_continued_frac_9020 0 = 9020 := by
  simp [compute_continued_frac_9020]

/-- Constant-step recurrence `compute_continued_frac_9020 (x + 1) = compute_continued_frac_9020 x + 9020`. -/
theorem compute_continued_frac_9020_succ (x : Nat) : compute_continued_frac_9020 (x + 1) = compute_continued_frac_9020 x + 9020 := by
  dsimp [compute_continued_frac_9020]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_9020_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_9020 x < compute_continued_frac_9020 y := by
  dsimp [compute_continued_frac_9020]
  omega

/-- Injectivity of `compute_continued_frac_9020` on `Nat`. -/
theorem compute_continued_frac_9020_injective {x y : Nat} (h : compute_continued_frac_9020 x = compute_continued_frac_9020 y) : x = y := by
  dsimp [compute_continued_frac_9020] at h
  omega

/-- Factorization `compute_continued_frac_9020 x = 9020 * (x + 1)`. -/
theorem compute_continued_frac_9020_factor (x : Nat) : compute_continued_frac_9020 x = 9020 * (x + 1) := by
  dsimp [compute_continued_frac_9020]
  omega

/-- Divisibility: `9020` divides every value of `compute_continued_frac_9020`. -/
theorem compute_continued_frac_9020_dvd (x : Nat) : 9020 ∣ compute_continued_frac_9020 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_9020]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_9020_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_9020 x ≤ compute_continued_frac_9020 y := by
  dsimp [compute_continued_frac_9020]
  omega

#guard compute_continued_frac_9020 0 == 9020
#guard compute_continued_frac_9020 1 == 18040
#guard compute_continued_frac_9020 2 == 27060
#eval compute_continued_frac_9020 2
