/-! # Fibonacci matrix power step (order 8018)
Formal Lean 4 verification for `compute_fibonacci_matrix_8018` in linear recurrences.
-/

/-- Linear recurrence model `x * 8018 + 8018` for Fibonacci matrix power step order 8018. -/
def compute_fibonacci_matrix_8018 (x : Nat) : Nat :=
  x * 8018 + 8018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_8018_pos (x : Nat) : compute_fibonacci_matrix_8018 x > 0 := by
  dsimp [compute_fibonacci_matrix_8018]
  omega

/-- Base value at zero equals `8018`. -/
theorem compute_fibonacci_matrix_8018_zero : compute_fibonacci_matrix_8018 0 = 8018 := by
  simp [compute_fibonacci_matrix_8018]

/-- Constant-step recurrence `compute_fibonacci_matrix_8018 (x + 1) = compute_fibonacci_matrix_8018 x + 8018`. -/
theorem compute_fibonacci_matrix_8018_succ (x : Nat) : compute_fibonacci_matrix_8018 (x + 1) = compute_fibonacci_matrix_8018 x + 8018 := by
  dsimp [compute_fibonacci_matrix_8018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_8018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_8018 x < compute_fibonacci_matrix_8018 y := by
  dsimp [compute_fibonacci_matrix_8018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_8018` on `Nat`. -/
theorem compute_fibonacci_matrix_8018_injective {x y : Nat} (h : compute_fibonacci_matrix_8018 x = compute_fibonacci_matrix_8018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_8018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_8018 x = 8018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_8018_factor (x : Nat) : compute_fibonacci_matrix_8018 x = 8018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_8018]
  omega

/-- Divisibility: `8018` divides every value of `compute_fibonacci_matrix_8018`. -/
theorem compute_fibonacci_matrix_8018_dvd (x : Nat) : 8018 ∣ compute_fibonacci_matrix_8018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_8018]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_8018_diff (x k : Nat) : compute_fibonacci_matrix_8018 (x + k) - compute_fibonacci_matrix_8018 x = k * 8018 := by
  dsimp [compute_fibonacci_matrix_8018]
  omega

#guard compute_fibonacci_matrix_8018 0 == 8018
#guard compute_fibonacci_matrix_8018 1 == 16036
#guard compute_fibonacci_matrix_8018 2 == 24054
#eval compute_fibonacci_matrix_8018 2
