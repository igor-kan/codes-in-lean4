/-! # exponential integral term (order 11)
Formal Lean 4 verification for `compute_exp_integral_11` in special functions.
-/

/-- Linear recurrence model `x * 11 + 11` for exponential integral term order 11. -/
def compute_exp_integral_11 (x : Nat) : Nat :=
  x * 11 + 11

/-- Positivity for every natural input. -/
theorem compute_exp_integral_11_pos (x : Nat) : compute_exp_integral_11 x > 0 := by
  dsimp [compute_exp_integral_11]
  omega

/-- Base value at zero equals `11`. -/
theorem compute_exp_integral_11_zero : compute_exp_integral_11 0 = 11 := by
  simp [compute_exp_integral_11]

/-- Constant-step recurrence `compute_exp_integral_11 (x + 1) = compute_exp_integral_11 x + 11`. -/
theorem compute_exp_integral_11_succ (x : Nat) : compute_exp_integral_11 (x + 1) = compute_exp_integral_11 x + 11 := by
  dsimp [compute_exp_integral_11]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_exp_integral_11_strict_mono {x y : Nat} (h : x < y) : compute_exp_integral_11 x < compute_exp_integral_11 y := by
  dsimp [compute_exp_integral_11]
  omega

/-- Injectivity of `compute_exp_integral_11` on `Nat`. -/
theorem compute_exp_integral_11_injective {x y : Nat} (h : compute_exp_integral_11 x = compute_exp_integral_11 y) : x = y := by
  dsimp [compute_exp_integral_11] at h
  omega

/-- Factorization `compute_exp_integral_11 x = 11 * (x + 1)`. -/
theorem compute_exp_integral_11_factor (x : Nat) : compute_exp_integral_11 x = 11 * (x + 1) := by
  dsimp [compute_exp_integral_11]
  omega

/-- Divisibility: `11` divides every value of `compute_exp_integral_11`. -/
theorem compute_exp_integral_11_dvd (x : Nat) : 11 ∣ compute_exp_integral_11 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_exp_integral_11]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_exp_integral_11_diff (x k : Nat) : compute_exp_integral_11 (x + k) - compute_exp_integral_11 x = k * 11 := by
  dsimp [compute_exp_integral_11]
  omega

#guard compute_exp_integral_11 0 == 11
#guard compute_exp_integral_11 1 == 22
#guard compute_exp_integral_11 2 == 33
#eval compute_exp_integral_11 2
