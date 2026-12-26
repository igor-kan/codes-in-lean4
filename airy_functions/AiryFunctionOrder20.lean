/-! # Airy function series component (order 20)
Formal Lean 4 verification for `compute_airy_function_20` in special functions.
-/

/-- Linear recurrence model `x * 20 + 20` for Airy function series component order 20. -/
def compute_airy_function_20 (x : Nat) : Nat :=
  x * 20 + 20

/-- Positivity for every natural input. -/
theorem compute_airy_function_20_pos (x : Nat) : compute_airy_function_20 x > 0 := by
  dsimp [compute_airy_function_20]
  omega

/-- Base value at zero equals `20`. -/
theorem compute_airy_function_20_zero : compute_airy_function_20 0 = 20 := by
  simp [compute_airy_function_20]

/-- Constant-step recurrence `compute_airy_function_20 (x + 1) = compute_airy_function_20 x + 20`. -/
theorem compute_airy_function_20_succ (x : Nat) : compute_airy_function_20 (x + 1) = compute_airy_function_20 x + 20 := by
  dsimp [compute_airy_function_20]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_20_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_20 x < compute_airy_function_20 y := by
  dsimp [compute_airy_function_20]
  omega

/-- Injectivity of `compute_airy_function_20` on `Nat`. -/
theorem compute_airy_function_20_injective {x y : Nat} (h : compute_airy_function_20 x = compute_airy_function_20 y) : x = y := by
  dsimp [compute_airy_function_20] at h
  omega

/-- Factorization `compute_airy_function_20 x = 20 * (x + 1)`. -/
theorem compute_airy_function_20_factor (x : Nat) : compute_airy_function_20 x = 20 * (x + 1) := by
  dsimp [compute_airy_function_20]
  omega

/-- Divisibility: `20` divides every value of `compute_airy_function_20`. -/
theorem compute_airy_function_20_dvd (x : Nat) : 20 ∣ compute_airy_function_20 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_20]
  omega

/-- Two-point sum linearity. -/
theorem compute_airy_function_20_sum (x y : Nat) : compute_airy_function_20 x + compute_airy_function_20 y = (x + y) * 20 + 40 := by
  dsimp [compute_airy_function_20]
  omega

#guard compute_airy_function_20 0 == 20
#guard compute_airy_function_20 1 == 40
#guard compute_airy_function_20 2 == 60
#eval compute_airy_function_20 2
