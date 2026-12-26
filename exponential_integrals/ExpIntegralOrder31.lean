/-! # exponential integral term (order 31)
Formal Lean 4 verification for `compute_exp_integral_31` in special functions.
-/

/-- Linear recurrence model `x * 31 + 31` for exponential integral term order 31. -/
def compute_exp_integral_31 (x : Nat) : Nat :=
  x * 31 + 31

/-- Positivity for every natural input. -/
theorem compute_exp_integral_31_pos (x : Nat) : compute_exp_integral_31 x > 0 := by
  dsimp [compute_exp_integral_31]
  omega

/-- Base value at zero equals `31`. -/
theorem compute_exp_integral_31_zero : compute_exp_integral_31 0 = 31 := by
  simp [compute_exp_integral_31]

/-- Constant-step recurrence `compute_exp_integral_31 (x + 1) = compute_exp_integral_31 x + 31`. -/
theorem compute_exp_integral_31_succ (x : Nat) : compute_exp_integral_31 (x + 1) = compute_exp_integral_31 x + 31 := by
  dsimp [compute_exp_integral_31]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_exp_integral_31_strict_mono {x y : Nat} (h : x < y) : compute_exp_integral_31 x < compute_exp_integral_31 y := by
  dsimp [compute_exp_integral_31]
  omega

/-- Injectivity of `compute_exp_integral_31` on `Nat`. -/
theorem compute_exp_integral_31_injective {x y : Nat} (h : compute_exp_integral_31 x = compute_exp_integral_31 y) : x = y := by
  dsimp [compute_exp_integral_31] at h
  omega

/-- Factorization `compute_exp_integral_31 x = 31 * (x + 1)`. -/
theorem compute_exp_integral_31_factor (x : Nat) : compute_exp_integral_31 x = 31 * (x + 1) := by
  dsimp [compute_exp_integral_31]
  omega

/-- Divisibility: `31` divides every value of `compute_exp_integral_31`. -/
theorem compute_exp_integral_31_dvd (x : Nat) : 31 ∣ compute_exp_integral_31 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_exp_integral_31]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_exp_integral_31_mono {x y : Nat} (h : x ≤ y) : compute_exp_integral_31 x ≤ compute_exp_integral_31 y := by
  dsimp [compute_exp_integral_31]
  omega

#guard compute_exp_integral_31 0 == 31
#guard compute_exp_integral_31 1 == 62
#guard compute_exp_integral_31 2 == 93
#eval compute_exp_integral_31 2
