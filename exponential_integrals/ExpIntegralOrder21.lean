/-! # exponential integral term (order 21)
Formal Lean 4 verification for `compute_exp_integral_21` in special functions.
-/

/-- Linear recurrence model `x * 21 + 21` for exponential integral term order 21. -/
def compute_exp_integral_21 (x : Nat) : Nat :=
  x * 21 + 21

/-- Positivity for every natural input. -/
theorem compute_exp_integral_21_pos (x : Nat) : compute_exp_integral_21 x > 0 := by
  dsimp [compute_exp_integral_21]
  omega

/-- Base value at zero equals `21`. -/
theorem compute_exp_integral_21_zero : compute_exp_integral_21 0 = 21 := by
  simp [compute_exp_integral_21]

/-- Constant-step recurrence `compute_exp_integral_21 (x + 1) = compute_exp_integral_21 x + 21`. -/
theorem compute_exp_integral_21_succ (x : Nat) : compute_exp_integral_21 (x + 1) = compute_exp_integral_21 x + 21 := by
  dsimp [compute_exp_integral_21]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_exp_integral_21_strict_mono {x y : Nat} (h : x < y) : compute_exp_integral_21 x < compute_exp_integral_21 y := by
  dsimp [compute_exp_integral_21]
  omega

/-- Injectivity of `compute_exp_integral_21` on `Nat`. -/
theorem compute_exp_integral_21_injective {x y : Nat} (h : compute_exp_integral_21 x = compute_exp_integral_21 y) : x = y := by
  dsimp [compute_exp_integral_21] at h
  omega

/-- Factorization `compute_exp_integral_21 x = 21 * (x + 1)`. -/
theorem compute_exp_integral_21_factor (x : Nat) : compute_exp_integral_21 x = 21 * (x + 1) := by
  dsimp [compute_exp_integral_21]
  omega

/-- Divisibility: `21` divides every value of `compute_exp_integral_21`. -/
theorem compute_exp_integral_21_dvd (x : Nat) : 21 ∣ compute_exp_integral_21 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_exp_integral_21]
  omega

/-- Two-point sum linearity. -/
theorem compute_exp_integral_21_sum (x y : Nat) : compute_exp_integral_21 x + compute_exp_integral_21 y = (x + y) * 21 + 42 := by
  dsimp [compute_exp_integral_21]
  omega

#guard compute_exp_integral_21 0 == 21
#guard compute_exp_integral_21 1 == 42
#guard compute_exp_integral_21 2 == 63
#eval compute_exp_integral_21 2
