/-! # continued fraction approximant (order 10015)
Formal Lean 4 verification for `compute_continued_frac_10015` in rational approximation.
-/

/-- Linear recurrence model `x * 10015 + 10015` for continued fraction approximant order 10015. -/
def compute_continued_frac_10015 (x : Nat) : Nat :=
  x * 10015 + 10015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_10015_pos (x : Nat) : compute_continued_frac_10015 x > 0 := by
  dsimp [compute_continued_frac_10015]
  omega

/-- Base value at zero equals `10015`. -/
theorem compute_continued_frac_10015_zero : compute_continued_frac_10015 0 = 10015 := by
  simp [compute_continued_frac_10015]

/-- Constant-step recurrence `compute_continued_frac_10015 (x + 1) = compute_continued_frac_10015 x + 10015`. -/
theorem compute_continued_frac_10015_succ (x : Nat) : compute_continued_frac_10015 (x + 1) = compute_continued_frac_10015 x + 10015 := by
  dsimp [compute_continued_frac_10015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_10015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_10015 x < compute_continued_frac_10015 y := by
  dsimp [compute_continued_frac_10015]
  omega

/-- Injectivity of `compute_continued_frac_10015` on `Nat`. -/
theorem compute_continued_frac_10015_injective {x y : Nat} (h : compute_continued_frac_10015 x = compute_continued_frac_10015 y) : x = y := by
  dsimp [compute_continued_frac_10015] at h
  omega

/-- Factorization `compute_continued_frac_10015 x = 10015 * (x + 1)`. -/
theorem compute_continued_frac_10015_factor (x : Nat) : compute_continued_frac_10015 x = 10015 * (x + 1) := by
  dsimp [compute_continued_frac_10015]
  omega

/-- Divisibility: `10015` divides every value of `compute_continued_frac_10015`. -/
theorem compute_continued_frac_10015_dvd (x : Nat) : 10015 ∣ compute_continued_frac_10015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_10015]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_10015_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_10015 x ≤ compute_continued_frac_10015 y := by
  dsimp [compute_continued_frac_10015]
  omega

#guard compute_continued_frac_10015 0 == 10015
#guard compute_continued_frac_10015 1 == 20030
#guard compute_continued_frac_10015 2 == 30045
#eval compute_continued_frac_10015 2
