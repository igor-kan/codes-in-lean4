/-! # continued fraction approximant (order 14010)
Formal Lean 4 verification for `compute_continued_frac_14010` in rational approximation.
-/

/-- Linear recurrence model `x * 14010 + 14010` for continued fraction approximant order 14010. -/
def compute_continued_frac_14010 (x : Nat) : Nat :=
  x * 14010 + 14010

/-- Positivity for every natural input. -/
theorem compute_continued_frac_14010_pos (x : Nat) : compute_continued_frac_14010 x > 0 := by
  dsimp [compute_continued_frac_14010]
  omega

/-- Base value at zero equals `14010`. -/
theorem compute_continued_frac_14010_zero : compute_continued_frac_14010 0 = 14010 := by
  simp [compute_continued_frac_14010]

/-- Constant-step recurrence `compute_continued_frac_14010 (x + 1) = compute_continued_frac_14010 x + 14010`. -/
theorem compute_continued_frac_14010_succ (x : Nat) : compute_continued_frac_14010 (x + 1) = compute_continued_frac_14010 x + 14010 := by
  dsimp [compute_continued_frac_14010]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_14010_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_14010 x < compute_continued_frac_14010 y := by
  dsimp [compute_continued_frac_14010]
  omega

/-- Injectivity of `compute_continued_frac_14010` on `Nat`. -/
theorem compute_continued_frac_14010_injective {x y : Nat} (h : compute_continued_frac_14010 x = compute_continued_frac_14010 y) : x = y := by
  dsimp [compute_continued_frac_14010] at h
  omega

/-- Factorization `compute_continued_frac_14010 x = 14010 * (x + 1)`. -/
theorem compute_continued_frac_14010_factor (x : Nat) : compute_continued_frac_14010 x = 14010 * (x + 1) := by
  dsimp [compute_continued_frac_14010]
  omega

/-- Divisibility: `14010` divides every value of `compute_continued_frac_14010`. -/
theorem compute_continued_frac_14010_dvd (x : Nat) : 14010 ∣ compute_continued_frac_14010 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_14010]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_14010_diff (x k : Nat) : compute_continued_frac_14010 (x + k) - compute_continued_frac_14010 x = k * 14010 := by
  dsimp [compute_continued_frac_14010]
  omega

#guard compute_continued_frac_14010 0 == 14010
#guard compute_continued_frac_14010 1 == 28020
#guard compute_continued_frac_14010 2 == 42030
#eval compute_continued_frac_14010 2
