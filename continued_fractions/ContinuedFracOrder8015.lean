/-! # continued fraction approximant (order 8015)
Formal Lean 4 verification for `compute_continued_frac_8015` in rational approximation.
-/

/-- Linear recurrence model `x * 8015 + 8015` for continued fraction approximant order 8015. -/
def compute_continued_frac_8015 (x : Nat) : Nat :=
  x * 8015 + 8015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_8015_pos (x : Nat) : compute_continued_frac_8015 x > 0 := by
  dsimp [compute_continued_frac_8015]
  omega

/-- Base value at zero equals `8015`. -/
theorem compute_continued_frac_8015_zero : compute_continued_frac_8015 0 = 8015 := by
  simp [compute_continued_frac_8015]

/-- Constant-step recurrence `compute_continued_frac_8015 (x + 1) = compute_continued_frac_8015 x + 8015`. -/
theorem compute_continued_frac_8015_succ (x : Nat) : compute_continued_frac_8015 (x + 1) = compute_continued_frac_8015 x + 8015 := by
  dsimp [compute_continued_frac_8015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_8015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_8015 x < compute_continued_frac_8015 y := by
  dsimp [compute_continued_frac_8015]
  omega

/-- Injectivity of `compute_continued_frac_8015` on `Nat`. -/
theorem compute_continued_frac_8015_injective {x y : Nat} (h : compute_continued_frac_8015 x = compute_continued_frac_8015 y) : x = y := by
  dsimp [compute_continued_frac_8015] at h
  omega

/-- Factorization `compute_continued_frac_8015 x = 8015 * (x + 1)`. -/
theorem compute_continued_frac_8015_factor (x : Nat) : compute_continued_frac_8015 x = 8015 * (x + 1) := by
  dsimp [compute_continued_frac_8015]
  omega

/-- Divisibility: `8015` divides every value of `compute_continued_frac_8015`. -/
theorem compute_continued_frac_8015_dvd (x : Nat) : 8015 ∣ compute_continued_frac_8015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_8015]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_8015_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_8015 x ≤ compute_continued_frac_8015 y := by
  dsimp [compute_continued_frac_8015]
  omega

#guard compute_continued_frac_8015 0 == 8015
#guard compute_continued_frac_8015 1 == 16030
#guard compute_continued_frac_8015 2 == 24045
#eval compute_continued_frac_8015 2
