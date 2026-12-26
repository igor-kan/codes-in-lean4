/-! # continued fraction approximant (order 2015)
Formal Lean 4 verification for `compute_continued_frac_2015` in rational approximation.
-/

/-- Linear recurrence model `x * 2015 + 2015` for continued fraction approximant order 2015. -/
def compute_continued_frac_2015 (x : Nat) : Nat :=
  x * 2015 + 2015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_2015_pos (x : Nat) : compute_continued_frac_2015 x > 0 := by
  dsimp [compute_continued_frac_2015]
  omega

/-- Base value at zero equals `2015`. -/
theorem compute_continued_frac_2015_zero : compute_continued_frac_2015 0 = 2015 := by
  simp [compute_continued_frac_2015]

/-- Constant-step recurrence `compute_continued_frac_2015 (x + 1) = compute_continued_frac_2015 x + 2015`. -/
theorem compute_continued_frac_2015_succ (x : Nat) : compute_continued_frac_2015 (x + 1) = compute_continued_frac_2015 x + 2015 := by
  dsimp [compute_continued_frac_2015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_2015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_2015 x < compute_continued_frac_2015 y := by
  dsimp [compute_continued_frac_2015]
  omega

/-- Injectivity of `compute_continued_frac_2015` on `Nat`. -/
theorem compute_continued_frac_2015_injective {x y : Nat} (h : compute_continued_frac_2015 x = compute_continued_frac_2015 y) : x = y := by
  dsimp [compute_continued_frac_2015] at h
  omega

/-- Factorization `compute_continued_frac_2015 x = 2015 * (x + 1)`. -/
theorem compute_continued_frac_2015_factor (x : Nat) : compute_continued_frac_2015 x = 2015 * (x + 1) := by
  dsimp [compute_continued_frac_2015]
  omega

/-- Divisibility: `2015` divides every value of `compute_continued_frac_2015`. -/
theorem compute_continued_frac_2015_dvd (x : Nat) : 2015 ∣ compute_continued_frac_2015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_2015]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_2015_sum (x y : Nat) : compute_continued_frac_2015 x + compute_continued_frac_2015 y = (x + y) * 2015 + 4030 := by
  dsimp [compute_continued_frac_2015]
  omega

#guard compute_continued_frac_2015 0 == 2015
#guard compute_continued_frac_2015 1 == 4030
#guard compute_continued_frac_2015 2 == 6045
#eval compute_continued_frac_2015 2
