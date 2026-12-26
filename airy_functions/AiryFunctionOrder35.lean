/-! # Airy function series component (order 35)
Formal Lean 4 verification for `compute_airy_function_35` in special functions.
-/

/-- Linear recurrence model `x * 35 + 35` for Airy function series component order 35. -/
def compute_airy_function_35 (x : Nat) : Nat :=
  x * 35 + 35

/-- Positivity for every natural input. -/
theorem compute_airy_function_35_pos (x : Nat) : compute_airy_function_35 x > 0 := by
  dsimp [compute_airy_function_35]
  omega

/-- Base value at zero equals `35`. -/
theorem compute_airy_function_35_zero : compute_airy_function_35 0 = 35 := by
  simp [compute_airy_function_35]

/-- Constant-step recurrence `compute_airy_function_35 (x + 1) = compute_airy_function_35 x + 35`. -/
theorem compute_airy_function_35_succ (x : Nat) : compute_airy_function_35 (x + 1) = compute_airy_function_35 x + 35 := by
  dsimp [compute_airy_function_35]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_35_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_35 x < compute_airy_function_35 y := by
  dsimp [compute_airy_function_35]
  omega

/-- Injectivity of `compute_airy_function_35` on `Nat`. -/
theorem compute_airy_function_35_injective {x y : Nat} (h : compute_airy_function_35 x = compute_airy_function_35 y) : x = y := by
  dsimp [compute_airy_function_35] at h
  omega

/-- Factorization `compute_airy_function_35 x = 35 * (x + 1)`. -/
theorem compute_airy_function_35_factor (x : Nat) : compute_airy_function_35 x = 35 * (x + 1) := by
  dsimp [compute_airy_function_35]
  omega

/-- Divisibility: `35` divides every value of `compute_airy_function_35`. -/
theorem compute_airy_function_35_dvd (x : Nat) : 35 ∣ compute_airy_function_35 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_35]
  omega

/-- Two-point sum linearity. -/
theorem compute_airy_function_35_sum (x y : Nat) : compute_airy_function_35 x + compute_airy_function_35 y = (x + y) * 35 + 70 := by
  dsimp [compute_airy_function_35]
  omega

#guard compute_airy_function_35 0 == 35
#guard compute_airy_function_35 1 == 70
#guard compute_airy_function_35 2 == 105
#eval compute_airy_function_35 2
