/-! # Pade approximant (order 2016)
Formal Lean 4 verification for `compute_pade_approx_2016` in rational approximation.
-/

/-- Linear recurrence model `x * 2016 + 2016` for Pade approximant order 2016. -/
def compute_pade_approx_2016 (x : Nat) : Nat :=
  x * 2016 + 2016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_2016_pos (x : Nat) : compute_pade_approx_2016 x > 0 := by
  dsimp [compute_pade_approx_2016]
  omega

/-- Base value at zero equals `2016`. -/
theorem compute_pade_approx_2016_zero : compute_pade_approx_2016 0 = 2016 := by
  simp [compute_pade_approx_2016]

/-- Constant-step recurrence `compute_pade_approx_2016 (x + 1) = compute_pade_approx_2016 x + 2016`. -/
theorem compute_pade_approx_2016_succ (x : Nat) : compute_pade_approx_2016 (x + 1) = compute_pade_approx_2016 x + 2016 := by
  dsimp [compute_pade_approx_2016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_2016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_2016 x < compute_pade_approx_2016 y := by
  dsimp [compute_pade_approx_2016]
  omega

/-- Injectivity of `compute_pade_approx_2016` on `Nat`. -/
theorem compute_pade_approx_2016_injective {x y : Nat} (h : compute_pade_approx_2016 x = compute_pade_approx_2016 y) : x = y := by
  dsimp [compute_pade_approx_2016] at h
  omega

/-- Factorization `compute_pade_approx_2016 x = 2016 * (x + 1)`. -/
theorem compute_pade_approx_2016_factor (x : Nat) : compute_pade_approx_2016 x = 2016 * (x + 1) := by
  dsimp [compute_pade_approx_2016]
  omega

/-- Divisibility: `2016` divides every value of `compute_pade_approx_2016`. -/
theorem compute_pade_approx_2016_dvd (x : Nat) : 2016 ∣ compute_pade_approx_2016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_2016]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_2016_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_2016 x ≤ compute_pade_approx_2016 y := by
  dsimp [compute_pade_approx_2016]
  omega

#guard compute_pade_approx_2016 0 == 2016
#guard compute_pade_approx_2016 1 == 4032
#guard compute_pade_approx_2016 2 == 6048
#eval compute_pade_approx_2016 2
