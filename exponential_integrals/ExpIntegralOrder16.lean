/-! # exponential integral term (order 16)
Formal Lean 4 verification for `compute_exp_integral_16` in special functions.
-/

/-- Linear recurrence model `x * 16 + 16` for exponential integral term order 16. -/
def compute_exp_integral_16 (x : Nat) : Nat :=
  x * 16 + 16

/-- Positivity for every natural input. -/
theorem compute_exp_integral_16_pos (x : Nat) : compute_exp_integral_16 x > 0 := by
  dsimp [compute_exp_integral_16]
  omega

/-- Base value at zero equals `16`. -/
theorem compute_exp_integral_16_zero : compute_exp_integral_16 0 = 16 := by
  simp [compute_exp_integral_16]

/-- Constant-step recurrence `compute_exp_integral_16 (x + 1) = compute_exp_integral_16 x + 16`. -/
theorem compute_exp_integral_16_succ (x : Nat) : compute_exp_integral_16 (x + 1) = compute_exp_integral_16 x + 16 := by
  dsimp [compute_exp_integral_16]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_exp_integral_16_strict_mono {x y : Nat} (h : x < y) : compute_exp_integral_16 x < compute_exp_integral_16 y := by
  dsimp [compute_exp_integral_16]
  omega

/-- Injectivity of `compute_exp_integral_16` on `Nat`. -/
theorem compute_exp_integral_16_injective {x y : Nat} (h : compute_exp_integral_16 x = compute_exp_integral_16 y) : x = y := by
  dsimp [compute_exp_integral_16] at h
  omega

/-- Factorization `compute_exp_integral_16 x = 16 * (x + 1)`. -/
theorem compute_exp_integral_16_factor (x : Nat) : compute_exp_integral_16 x = 16 * (x + 1) := by
  dsimp [compute_exp_integral_16]
  omega

/-- Divisibility: `16` divides every value of `compute_exp_integral_16`. -/
theorem compute_exp_integral_16_dvd (x : Nat) : 16 ∣ compute_exp_integral_16 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_exp_integral_16]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_exp_integral_16_mono {x y : Nat} (h : x ≤ y) : compute_exp_integral_16 x ≤ compute_exp_integral_16 y := by
  dsimp [compute_exp_integral_16]
  omega

#guard compute_exp_integral_16 0 == 16
#guard compute_exp_integral_16 1 == 32
#guard compute_exp_integral_16 2 == 48
#eval compute_exp_integral_16 2
