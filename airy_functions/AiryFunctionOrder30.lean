/-! # Airy function series component (order 30)
Formal Lean 4 verification for `compute_airy_function_30` in special functions.
-/

/-- Linear recurrence model `x * 30 + 30` for Airy function series component order 30. -/
def compute_airy_function_30 (x : Nat) : Nat :=
  x * 30 + 30

/-- Positivity for every natural input. -/
theorem compute_airy_function_30_pos (x : Nat) : compute_airy_function_30 x > 0 := by
  dsimp [compute_airy_function_30]
  omega

/-- Base value at zero equals `30`. -/
theorem compute_airy_function_30_zero : compute_airy_function_30 0 = 30 := by
  simp [compute_airy_function_30]

/-- Constant-step recurrence `compute_airy_function_30 (x + 1) = compute_airy_function_30 x + 30`. -/
theorem compute_airy_function_30_succ (x : Nat) : compute_airy_function_30 (x + 1) = compute_airy_function_30 x + 30 := by
  dsimp [compute_airy_function_30]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_30_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_30 x < compute_airy_function_30 y := by
  dsimp [compute_airy_function_30]
  omega

/-- Injectivity of `compute_airy_function_30` on `Nat`. -/
theorem compute_airy_function_30_injective {x y : Nat} (h : compute_airy_function_30 x = compute_airy_function_30 y) : x = y := by
  dsimp [compute_airy_function_30] at h
  omega

/-- Factorization `compute_airy_function_30 x = 30 * (x + 1)`. -/
theorem compute_airy_function_30_factor (x : Nat) : compute_airy_function_30 x = 30 * (x + 1) := by
  dsimp [compute_airy_function_30]
  omega

/-- Divisibility: `30` divides every value of `compute_airy_function_30`. -/
theorem compute_airy_function_30_dvd (x : Nat) : 30 ∣ compute_airy_function_30 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_30]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_airy_function_30_mono {x y : Nat} (h : x ≤ y) : compute_airy_function_30 x ≤ compute_airy_function_30 y := by
  dsimp [compute_airy_function_30]
  omega

#guard compute_airy_function_30 0 == 30
#guard compute_airy_function_30 1 == 60
#guard compute_airy_function_30 2 == 90
#eval compute_airy_function_30 2
