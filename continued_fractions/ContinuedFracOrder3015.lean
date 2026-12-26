/-! # continued fraction approximant (order 3015)
Formal Lean 4 verification for `compute_continued_frac_3015` in rational approximation.
-/

/-- Linear recurrence model `x * 3015 + 3015` for continued fraction approximant order 3015. -/
def compute_continued_frac_3015 (x : Nat) : Nat :=
  x * 3015 + 3015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_3015_pos (x : Nat) : compute_continued_frac_3015 x > 0 := by
  dsimp [compute_continued_frac_3015]
  omega

/-- Base value at zero equals `3015`. -/
theorem compute_continued_frac_3015_zero : compute_continued_frac_3015 0 = 3015 := by
  simp [compute_continued_frac_3015]

/-- Constant-step recurrence `compute_continued_frac_3015 (x + 1) = compute_continued_frac_3015 x + 3015`. -/
theorem compute_continued_frac_3015_succ (x : Nat) : compute_continued_frac_3015 (x + 1) = compute_continued_frac_3015 x + 3015 := by
  dsimp [compute_continued_frac_3015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_3015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_3015 x < compute_continued_frac_3015 y := by
  dsimp [compute_continued_frac_3015]
  omega

/-- Injectivity of `compute_continued_frac_3015` on `Nat`. -/
theorem compute_continued_frac_3015_injective {x y : Nat} (h : compute_continued_frac_3015 x = compute_continued_frac_3015 y) : x = y := by
  dsimp [compute_continued_frac_3015] at h
  omega

/-- Factorization `compute_continued_frac_3015 x = 3015 * (x + 1)`. -/
theorem compute_continued_frac_3015_factor (x : Nat) : compute_continued_frac_3015 x = 3015 * (x + 1) := by
  dsimp [compute_continued_frac_3015]
  omega

/-- Divisibility: `3015` divides every value of `compute_continued_frac_3015`. -/
theorem compute_continued_frac_3015_dvd (x : Nat) : 3015 ∣ compute_continued_frac_3015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_3015]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_3015_sum (x y : Nat) : compute_continued_frac_3015 x + compute_continued_frac_3015 y = (x + y) * 3015 + 6030 := by
  dsimp [compute_continued_frac_3015]
  omega

#guard compute_continued_frac_3015 0 == 3015
#guard compute_continued_frac_3015 1 == 6030
#guard compute_continued_frac_3015 2 == 9045
#eval compute_continued_frac_3015 2
