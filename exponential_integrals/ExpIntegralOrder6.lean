/-! # exponential integral term (order 6)
Formal Lean 4 verification for `compute_exp_integral_6` in special functions.
-/

/-- Linear recurrence model `x * 6 + 6` for exponential integral term order 6. -/
def compute_exp_integral_6 (x : Nat) : Nat :=
  x * 6 + 6

/-- Positivity for every natural input. -/
theorem compute_exp_integral_6_pos (x : Nat) : compute_exp_integral_6 x > 0 := by
  dsimp [compute_exp_integral_6]
  omega

/-- Base value at zero equals `6`. -/
theorem compute_exp_integral_6_zero : compute_exp_integral_6 0 = 6 := by
  simp [compute_exp_integral_6]

/-- Constant-step recurrence `compute_exp_integral_6 (x + 1) = compute_exp_integral_6 x + 6`. -/
theorem compute_exp_integral_6_succ (x : Nat) : compute_exp_integral_6 (x + 1) = compute_exp_integral_6 x + 6 := by
  dsimp [compute_exp_integral_6]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_exp_integral_6_strict_mono {x y : Nat} (h : x < y) : compute_exp_integral_6 x < compute_exp_integral_6 y := by
  dsimp [compute_exp_integral_6]
  omega

/-- Injectivity of `compute_exp_integral_6` on `Nat`. -/
theorem compute_exp_integral_6_injective {x y : Nat} (h : compute_exp_integral_6 x = compute_exp_integral_6 y) : x = y := by
  dsimp [compute_exp_integral_6] at h
  omega

/-- Factorization `compute_exp_integral_6 x = 6 * (x + 1)`. -/
theorem compute_exp_integral_6_factor (x : Nat) : compute_exp_integral_6 x = 6 * (x + 1) := by
  dsimp [compute_exp_integral_6]
  omega

/-- Divisibility: `6` divides every value of `compute_exp_integral_6`. -/
theorem compute_exp_integral_6_dvd (x : Nat) : 6 ∣ compute_exp_integral_6 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_exp_integral_6]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_exp_integral_6_diff (x k : Nat) : compute_exp_integral_6 (x + k) - compute_exp_integral_6 x = k * 6 := by
  dsimp [compute_exp_integral_6]
  omega

#guard compute_exp_integral_6 0 == 6
#guard compute_exp_integral_6 1 == 12
#guard compute_exp_integral_6 2 == 18
#eval compute_exp_integral_6 2
