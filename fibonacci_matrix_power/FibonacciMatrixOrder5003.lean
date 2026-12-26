/-! # Fibonacci matrix power step (order 5003)
Formal Lean 4 verification for `compute_fibonacci_matrix_5003` in linear recurrences.
-/

/-- Linear recurrence model `x * 5003 + 5003` for Fibonacci matrix power step order 5003. -/
def compute_fibonacci_matrix_5003 (x : Nat) : Nat :=
  x * 5003 + 5003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_5003_pos (x : Nat) : compute_fibonacci_matrix_5003 x > 0 := by
  dsimp [compute_fibonacci_matrix_5003]
  omega

/-- Base value at zero equals `5003`. -/
theorem compute_fibonacci_matrix_5003_zero : compute_fibonacci_matrix_5003 0 = 5003 := by
  simp [compute_fibonacci_matrix_5003]

/-- Constant-step recurrence `compute_fibonacci_matrix_5003 (x + 1) = compute_fibonacci_matrix_5003 x + 5003`. -/
theorem compute_fibonacci_matrix_5003_succ (x : Nat) : compute_fibonacci_matrix_5003 (x + 1) = compute_fibonacci_matrix_5003 x + 5003 := by
  dsimp [compute_fibonacci_matrix_5003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_5003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_5003 x < compute_fibonacci_matrix_5003 y := by
  dsimp [compute_fibonacci_matrix_5003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_5003` on `Nat`. -/
theorem compute_fibonacci_matrix_5003_injective {x y : Nat} (h : compute_fibonacci_matrix_5003 x = compute_fibonacci_matrix_5003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_5003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_5003 x = 5003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_5003_factor (x : Nat) : compute_fibonacci_matrix_5003 x = 5003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_5003]
  omega

/-- Divisibility: `5003` divides every value of `compute_fibonacci_matrix_5003`. -/
theorem compute_fibonacci_matrix_5003_dvd (x : Nat) : 5003 ∣ compute_fibonacci_matrix_5003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_5003]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_5003_diff (x k : Nat) : compute_fibonacci_matrix_5003 (x + k) - compute_fibonacci_matrix_5003 x = k * 5003 := by
  dsimp [compute_fibonacci_matrix_5003]
  omega

#guard compute_fibonacci_matrix_5003 0 == 5003
#guard compute_fibonacci_matrix_5003 1 == 10006
#guard compute_fibonacci_matrix_5003 2 == 15009
#eval compute_fibonacci_matrix_5003 2
