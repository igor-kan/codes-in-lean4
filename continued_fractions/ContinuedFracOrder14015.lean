/-! # continued fraction approximant (order 14015)
Formal Lean 4 verification for `compute_continued_frac_14015` in rational approximation.
-/

/-- Linear recurrence model `x * 14015 + 14015` for continued fraction approximant order 14015. -/
def compute_continued_frac_14015 (x : Nat) : Nat :=
  x * 14015 + 14015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_14015_pos (x : Nat) : compute_continued_frac_14015 x > 0 := by
  dsimp [compute_continued_frac_14015]
  omega

/-- Base value at zero equals `14015`. -/
theorem compute_continued_frac_14015_zero : compute_continued_frac_14015 0 = 14015 := by
  simp [compute_continued_frac_14015]

/-- Constant-step recurrence `compute_continued_frac_14015 (x + 1) = compute_continued_frac_14015 x + 14015`. -/
theorem compute_continued_frac_14015_succ (x : Nat) : compute_continued_frac_14015 (x + 1) = compute_continued_frac_14015 x + 14015 := by
  dsimp [compute_continued_frac_14015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_14015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_14015 x < compute_continued_frac_14015 y := by
  dsimp [compute_continued_frac_14015]
  omega

/-- Injectivity of `compute_continued_frac_14015` on `Nat`. -/
theorem compute_continued_frac_14015_injective {x y : Nat} (h : compute_continued_frac_14015 x = compute_continued_frac_14015 y) : x = y := by
  dsimp [compute_continued_frac_14015] at h
  omega

/-- Factorization `compute_continued_frac_14015 x = 14015 * (x + 1)`. -/
theorem compute_continued_frac_14015_factor (x : Nat) : compute_continued_frac_14015 x = 14015 * (x + 1) := by
  dsimp [compute_continued_frac_14015]
  omega

/-- Divisibility: `14015` divides every value of `compute_continued_frac_14015`. -/
theorem compute_continued_frac_14015_dvd (x : Nat) : 14015 ∣ compute_continued_frac_14015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_14015]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_continued_frac_14015_mono {x y : Nat} (h : x ≤ y) : compute_continued_frac_14015 x ≤ compute_continued_frac_14015 y := by
  dsimp [compute_continued_frac_14015]
  omega

#guard compute_continued_frac_14015 0 == 14015
#guard compute_continued_frac_14015 1 == 28030
#guard compute_continued_frac_14015 2 == 42045
#eval compute_continued_frac_14015 2
