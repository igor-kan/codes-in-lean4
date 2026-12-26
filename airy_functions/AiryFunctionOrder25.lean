/-! # Airy function series component (order 25)
Formal Lean 4 verification for `compute_airy_function_25` in special functions.
-/

/-- Linear recurrence model `x * 25 + 25` for Airy function series component order 25. -/
def compute_airy_function_25 (x : Nat) : Nat :=
  x * 25 + 25

/-- Positivity for every natural input. -/
theorem compute_airy_function_25_pos (x : Nat) : compute_airy_function_25 x > 0 := by
  dsimp [compute_airy_function_25]
  omega

/-- Base value at zero equals `25`. -/
theorem compute_airy_function_25_zero : compute_airy_function_25 0 = 25 := by
  simp [compute_airy_function_25]

/-- Constant-step recurrence `compute_airy_function_25 (x + 1) = compute_airy_function_25 x + 25`. -/
theorem compute_airy_function_25_succ (x : Nat) : compute_airy_function_25 (x + 1) = compute_airy_function_25 x + 25 := by
  dsimp [compute_airy_function_25]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_25_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_25 x < compute_airy_function_25 y := by
  dsimp [compute_airy_function_25]
  omega

/-- Injectivity of `compute_airy_function_25` on `Nat`. -/
theorem compute_airy_function_25_injective {x y : Nat} (h : compute_airy_function_25 x = compute_airy_function_25 y) : x = y := by
  dsimp [compute_airy_function_25] at h
  omega

/-- Factorization `compute_airy_function_25 x = 25 * (x + 1)`. -/
theorem compute_airy_function_25_factor (x : Nat) : compute_airy_function_25 x = 25 * (x + 1) := by
  dsimp [compute_airy_function_25]
  omega

/-- Divisibility: `25` divides every value of `compute_airy_function_25`. -/
theorem compute_airy_function_25_dvd (x : Nat) : 25 ∣ compute_airy_function_25 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_25]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_airy_function_25_diff (x k : Nat) : compute_airy_function_25 (x + k) - compute_airy_function_25 x = k * 25 := by
  dsimp [compute_airy_function_25]
  omega

#guard compute_airy_function_25 0 == 25
#guard compute_airy_function_25 1 == 50
#guard compute_airy_function_25 2 == 75
#eval compute_airy_function_25 2
