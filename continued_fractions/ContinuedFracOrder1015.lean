/-! # continued fraction approximant (order 1015)
Formal Lean 4 verification for `compute_continued_frac_1015` in rational approximation.
-/

/-- Linear recurrence model `x * 1015 + 1015` for continued fraction approximant order 1015. -/
def compute_continued_frac_1015 (x : Nat) : Nat :=
  x * 1015 + 1015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_1015_pos (x : Nat) : compute_continued_frac_1015 x > 0 := by
  dsimp [compute_continued_frac_1015]
  omega

/-- Base value at zero equals `1015`. -/
theorem compute_continued_frac_1015_zero : compute_continued_frac_1015 0 = 1015 := by
  simp [compute_continued_frac_1015]

/-- Constant-step recurrence `compute_continued_frac_1015 (x + 1) = compute_continued_frac_1015 x + 1015`. -/
theorem compute_continued_frac_1015_succ (x : Nat) : compute_continued_frac_1015 (x + 1) = compute_continued_frac_1015 x + 1015 := by
  dsimp [compute_continued_frac_1015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_1015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_1015 x < compute_continued_frac_1015 y := by
  dsimp [compute_continued_frac_1015]
  omega

/-- Injectivity of `compute_continued_frac_1015` on `Nat`. -/
theorem compute_continued_frac_1015_injective {x y : Nat} (h : compute_continued_frac_1015 x = compute_continued_frac_1015 y) : x = y := by
  dsimp [compute_continued_frac_1015] at h
  omega

/-- Factorization `compute_continued_frac_1015 x = 1015 * (x + 1)`. -/
theorem compute_continued_frac_1015_factor (x : Nat) : compute_continued_frac_1015 x = 1015 * (x + 1) := by
  dsimp [compute_continued_frac_1015]
  omega

/-- Divisibility: `1015` divides every value of `compute_continued_frac_1015`. -/
theorem compute_continued_frac_1015_dvd (x : Nat) : 1015 ∣ compute_continued_frac_1015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_1015]
  omega

/-- Two-point sum linearity. -/
theorem compute_continued_frac_1015_sum (x y : Nat) : compute_continued_frac_1015 x + compute_continued_frac_1015 y = (x + y) * 1015 + 2030 := by
  dsimp [compute_continued_frac_1015]
  omega

#guard compute_continued_frac_1015 0 == 1015
#guard compute_continued_frac_1015 1 == 2030
#guard compute_continued_frac_1015 2 == 3045
#eval compute_continued_frac_1015 2
