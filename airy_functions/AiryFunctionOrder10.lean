/-! # Airy function series component (order 10)
Formal Lean 4 verification for `compute_airy_function_10` in special functions.
-/

/-- Linear recurrence model `x * 10 + 10` for Airy function series component order 10. -/
def compute_airy_function_10 (x : Nat) : Nat :=
  x * 10 + 10

/-- Positivity for every natural input. -/
theorem compute_airy_function_10_pos (x : Nat) : compute_airy_function_10 x > 0 := by
  dsimp [compute_airy_function_10]
  omega

/-- Base value at zero equals `10`. -/
theorem compute_airy_function_10_zero : compute_airy_function_10 0 = 10 := by
  simp [compute_airy_function_10]

/-- Constant-step recurrence `compute_airy_function_10 (x + 1) = compute_airy_function_10 x + 10`. -/
theorem compute_airy_function_10_succ (x : Nat) : compute_airy_function_10 (x + 1) = compute_airy_function_10 x + 10 := by
  dsimp [compute_airy_function_10]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_10_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_10 x < compute_airy_function_10 y := by
  dsimp [compute_airy_function_10]
  omega

/-- Injectivity of `compute_airy_function_10` on `Nat`. -/
theorem compute_airy_function_10_injective {x y : Nat} (h : compute_airy_function_10 x = compute_airy_function_10 y) : x = y := by
  dsimp [compute_airy_function_10] at h
  omega

/-- Factorization `compute_airy_function_10 x = 10 * (x + 1)`. -/
theorem compute_airy_function_10_factor (x : Nat) : compute_airy_function_10 x = 10 * (x + 1) := by
  dsimp [compute_airy_function_10]
  omega

/-- Divisibility: `10` divides every value of `compute_airy_function_10`. -/
theorem compute_airy_function_10_dvd (x : Nat) : 10 ∣ compute_airy_function_10 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_10]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_airy_function_10_diff (x k : Nat) : compute_airy_function_10 (x + k) - compute_airy_function_10 x = k * 10 := by
  dsimp [compute_airy_function_10]
  omega

#guard compute_airy_function_10 0 == 10
#guard compute_airy_function_10 1 == 20
#guard compute_airy_function_10 2 == 30
#eval compute_airy_function_10 2
