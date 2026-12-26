/-! # exponential integral term (order 36)
Formal Lean 4 verification for `compute_exp_integral_36` in special functions.
-/

/-- Linear recurrence model `x * 36 + 36` for exponential integral term order 36. -/
def compute_exp_integral_36 (x : Nat) : Nat :=
  x * 36 + 36

/-- Positivity for every natural input. -/
theorem compute_exp_integral_36_pos (x : Nat) : compute_exp_integral_36 x > 0 := by
  dsimp [compute_exp_integral_36]
  omega

/-- Base value at zero equals `36`. -/
theorem compute_exp_integral_36_zero : compute_exp_integral_36 0 = 36 := by
  simp [compute_exp_integral_36]

/-- Constant-step recurrence `compute_exp_integral_36 (x + 1) = compute_exp_integral_36 x + 36`. -/
theorem compute_exp_integral_36_succ (x : Nat) : compute_exp_integral_36 (x + 1) = compute_exp_integral_36 x + 36 := by
  dsimp [compute_exp_integral_36]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_exp_integral_36_strict_mono {x y : Nat} (h : x < y) : compute_exp_integral_36 x < compute_exp_integral_36 y := by
  dsimp [compute_exp_integral_36]
  omega

/-- Injectivity of `compute_exp_integral_36` on `Nat`. -/
theorem compute_exp_integral_36_injective {x y : Nat} (h : compute_exp_integral_36 x = compute_exp_integral_36 y) : x = y := by
  dsimp [compute_exp_integral_36] at h
  omega

/-- Factorization `compute_exp_integral_36 x = 36 * (x + 1)`. -/
theorem compute_exp_integral_36_factor (x : Nat) : compute_exp_integral_36 x = 36 * (x + 1) := by
  dsimp [compute_exp_integral_36]
  omega

/-- Divisibility: `36` divides every value of `compute_exp_integral_36`. -/
theorem compute_exp_integral_36_dvd (x : Nat) : 36 ∣ compute_exp_integral_36 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_exp_integral_36]
  omega

/-- Two-point sum linearity. -/
theorem compute_exp_integral_36_sum (x y : Nat) : compute_exp_integral_36 x + compute_exp_integral_36 y = (x + y) * 36 + 72 := by
  dsimp [compute_exp_integral_36]
  omega

#guard compute_exp_integral_36 0 == 36
#guard compute_exp_integral_36 1 == 72
#guard compute_exp_integral_36 2 == 108
#eval compute_exp_integral_36 2
