/-! # Airy function series component (order 40)
Formal Lean 4 verification for `compute_airy_function_40` in special functions.
-/

/-- Linear recurrence model `x * 40 + 40` for Airy function series component order 40. -/
def compute_airy_function_40 (x : Nat) : Nat :=
  x * 40 + 40

/-- Positivity for every natural input. -/
theorem compute_airy_function_40_pos (x : Nat) : compute_airy_function_40 x > 0 := by
  dsimp [compute_airy_function_40]
  omega

/-- Base value at zero equals `40`. -/
theorem compute_airy_function_40_zero : compute_airy_function_40 0 = 40 := by
  simp [compute_airy_function_40]

/-- Constant-step recurrence `compute_airy_function_40 (x + 1) = compute_airy_function_40 x + 40`. -/
theorem compute_airy_function_40_succ (x : Nat) : compute_airy_function_40 (x + 1) = compute_airy_function_40 x + 40 := by
  dsimp [compute_airy_function_40]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_airy_function_40_strict_mono {x y : Nat} (h : x < y) : compute_airy_function_40 x < compute_airy_function_40 y := by
  dsimp [compute_airy_function_40]
  omega

/-- Injectivity of `compute_airy_function_40` on `Nat`. -/
theorem compute_airy_function_40_injective {x y : Nat} (h : compute_airy_function_40 x = compute_airy_function_40 y) : x = y := by
  dsimp [compute_airy_function_40] at h
  omega

/-- Factorization `compute_airy_function_40 x = 40 * (x + 1)`. -/
theorem compute_airy_function_40_factor (x : Nat) : compute_airy_function_40 x = 40 * (x + 1) := by
  dsimp [compute_airy_function_40]
  omega

/-- Divisibility: `40` divides every value of `compute_airy_function_40`. -/
theorem compute_airy_function_40_dvd (x : Nat) : 40 ∣ compute_airy_function_40 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_airy_function_40]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_airy_function_40_diff (x k : Nat) : compute_airy_function_40 (x + k) - compute_airy_function_40 x = k * 40 := by
  dsimp [compute_airy_function_40]
  omega

#guard compute_airy_function_40 0 == 40
#guard compute_airy_function_40 1 == 80
#guard compute_airy_function_40 2 == 120
#eval compute_airy_function_40 2
