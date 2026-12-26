/-! # continued fraction approximant (order 4015)
Formal Lean 4 verification for `compute_continued_frac_4015` in rational approximation.
-/

/-- Linear recurrence model `x * 4015 + 4015` for continued fraction approximant order 4015. -/
def compute_continued_frac_4015 (x : Nat) : Nat :=
  x * 4015 + 4015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_4015_pos (x : Nat) : compute_continued_frac_4015 x > 0 := by
  dsimp [compute_continued_frac_4015]
  omega

/-- Base value at zero equals `4015`. -/
theorem compute_continued_frac_4015_zero : compute_continued_frac_4015 0 = 4015 := by
  simp [compute_continued_frac_4015]

/-- Constant-step recurrence `compute_continued_frac_4015 (x + 1) = compute_continued_frac_4015 x + 4015`. -/
theorem compute_continued_frac_4015_succ (x : Nat) : compute_continued_frac_4015 (x + 1) = compute_continued_frac_4015 x + 4015 := by
  dsimp [compute_continued_frac_4015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_4015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_4015 x < compute_continued_frac_4015 y := by
  dsimp [compute_continued_frac_4015]
  omega

/-- Injectivity of `compute_continued_frac_4015` on `Nat`. -/
theorem compute_continued_frac_4015_injective {x y : Nat} (h : compute_continued_frac_4015 x = compute_continued_frac_4015 y) : x = y := by
  dsimp [compute_continued_frac_4015] at h
  omega

/-- Factorization `compute_continued_frac_4015 x = 4015 * (x + 1)`. -/
theorem compute_continued_frac_4015_factor (x : Nat) : compute_continued_frac_4015 x = 4015 * (x + 1) := by
  dsimp [compute_continued_frac_4015]
  omega

/-- Divisibility: `4015` divides every value of `compute_continued_frac_4015`. -/
theorem compute_continued_frac_4015_dvd (x : Nat) : 4015 ∣ compute_continued_frac_4015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_4015]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_4015_sum (x y : Nat) : compute_continued_frac_4015 x + compute_continued_frac_4015 y = (x + y) * 4015 + 8030 := by
  dsimp [compute_continued_frac_4015]
  omega

#guard compute_continued_frac_4015 0 == 4015
#guard compute_continued_frac_4015 1 == 8030
#guard compute_continued_frac_4015 2 == 12045
#eval compute_continued_frac_4015 2
