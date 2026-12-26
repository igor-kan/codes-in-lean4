/-! # Airy function series component (order 5)
Formal Lean 4 verification for `compute_airy_function_5` in special functions.
-/

/-- Linear recurrence model `x * 5 + 5` for Airy function series component order 5. -/
def compute_airy_function_5 (x : Nat) : Nat :=
  x * 5 + 5

/-- Positivity for every natural input. -/
theorem compute_airy_function_5_pos (x : Nat) : compute_airy_function_5 x > 0 := by
  dsimp [compute_airy_function_5]
  omega

/-- Base value at zero equals `5`. -/
theorem compute_airy_function_5_zero : compute_airy_function_5 0 = 5 := by
  simp [compute_airy_function_5]

/-- Constant-step recurrence `compute_airy_function_5 (x + 1) = compute_airy_function_5 x + 5`. -/
theorem compute_airy_function_5_succ (x : Nat) : compute_airy_function_5 (x + 1) = compute_airy_function_5 x + 5 := by
  dsimp [compute_airy_function_5]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_5_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_5 x < compute_airy_function_5 y := by
  dsimp [compute_airy_function_5]
  omega

/-- Injectivity of `compute_airy_function_5` on `Nat`. -/
theorem compute_airy_function_5_injective {x y : Nat} (h : compute_airy_function_5 x = compute_airy_function_5 y) : x = y := by
  dsimp [compute_airy_function_5] at h
  omega

/-- Factorization `compute_airy_function_5 x = 5 * (x + 1)`. -/
theorem compute_airy_function_5_factor (x : Nat) : compute_airy_function_5 x = 5 * (x + 1) := by
  dsimp [compute_airy_function_5]
  omega

/-- Divisibility: `5` divides every value of `compute_airy_function_5`. -/
theorem compute_airy_function_5_dvd (x : Nat) : 5 ∣ compute_airy_function_5 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_5]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_airy_function_5_mono {x y : Nat} (h : x ≤ y) : compute_airy_function_5 x ≤ compute_airy_function_5 y := by
  dsimp [compute_airy_function_5]
  omega

#guard compute_airy_function_5 0 == 5
#guard compute_airy_function_5 1 == 10
#guard compute_airy_function_5 2 == 15
#eval compute_airy_function_5 2
