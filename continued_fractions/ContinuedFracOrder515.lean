/-! # continued fraction approximant (order 515)
Formal Lean 4 verification for `compute_continued_frac_515` in rational approximation.
-/

/-- Linear recurrence model `x * 515 + 515` for continued fraction approximant order 515. -/
def compute_continued_frac_515 (x : Nat) : Nat :=
  x * 515 + 515

/-- Positivity for every natural input. -/
theorem compute_continued_frac_515_pos (x : Nat) : compute_continued_frac_515 x > 0 := by
  dsimp [compute_continued_frac_515]
  omega

/-- Base value at zero equals `515`. -/
theorem compute_continued_frac_515_zero : compute_continued_frac_515 0 = 515 := by
  simp [compute_continued_frac_515]

/-- Constant-step recurrence `compute_continued_frac_515 (x + 1) = compute_continued_frac_515 x + 515`. -/
theorem compute_continued_frac_515_succ (x : Nat) : compute_continued_frac_515 (x + 1) = compute_continued_frac_515 x + 515 := by
  dsimp [compute_continued_frac_515]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_515_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_515 x < compute_continued_frac_515 y := by
  dsimp [compute_continued_frac_515]
  omega

/-- Injectivity of `compute_continued_frac_515` on `Nat`. -/
theorem compute_continued_frac_515_injective {x y : Nat} (h : compute_continued_frac_515 x = compute_continued_frac_515 y) : x = y := by
  dsimp [compute_continued_frac_515] at h
  omega

/-- Factorization `compute_continued_frac_515 x = 515 * (x + 1)`. -/
theorem compute_continued_frac_515_factor (x : Nat) : compute_continued_frac_515 x = 515 * (x + 1) := by
  dsimp [compute_continued_frac_515]
  omega

/-- Divisibility: `515` divides every value of `compute_continued_frac_515`. -/
theorem compute_continued_frac_515_dvd (x : Nat) : 515 ∣ compute_continued_frac_515 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_515]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_515_diff (x k : Nat) : compute_continued_frac_515 (x + k) - compute_continued_frac_515 x = k * 515 := by
  dsimp [compute_continued_frac_515]
  omega

#guard compute_continued_frac_515 0 == 515
#guard compute_continued_frac_515 1 == 1030
#guard compute_continued_frac_515 2 == 1545
#eval compute_continued_frac_515 2
