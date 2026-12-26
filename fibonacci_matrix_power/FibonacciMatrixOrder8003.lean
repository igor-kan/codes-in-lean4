/-! # Fibonacci matrix power step (order 8003)
Formal Lean 4 verification for `compute_fibonacci_matrix_8003` in linear recurrences.
-/

/-- Linear recurrence model `x * 8003 + 8003` for Fibonacci matrix power step order 8003. -/
def compute_fibonacci_matrix_8003 (x : Nat) : Nat :=
  x * 8003 + 8003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_8003_pos (x : Nat) : compute_fibonacci_matrix_8003 x > 0 := by
  dsimp [compute_fibonacci_matrix_8003]
  omega

/-- Base value at zero equals `8003`. -/
theorem compute_fibonacci_matrix_8003_zero : compute_fibonacci_matrix_8003 0 = 8003 := by
  simp [compute_fibonacci_matrix_8003]

/-- Constant-step recurrence `compute_fibonacci_matrix_8003 (x + 1) = compute_fibonacci_matrix_8003 x + 8003`. -/
theorem compute_fibonacci_matrix_8003_succ (x : Nat) : compute_fibonacci_matrix_8003 (x + 1) = compute_fibonacci_matrix_8003 x + 8003 := by
  dsimp [compute_fibonacci_matrix_8003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_8003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_8003 x < compute_fibonacci_matrix_8003 y := by
  dsimp [compute_fibonacci_matrix_8003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_8003` on `Nat`. -/
theorem compute_fibonacci_matrix_8003_injective {x y : Nat} (h : compute_fibonacci_matrix_8003 x = compute_fibonacci_matrix_8003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_8003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_8003 x = 8003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_8003_factor (x : Nat) : compute_fibonacci_matrix_8003 x = 8003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_8003]
  omega

/-- Divisibility: `8003` divides every value of `compute_fibonacci_matrix_8003`. -/
theorem compute_fibonacci_matrix_8003_dvd (x : Nat) : 8003 ∣ compute_fibonacci_matrix_8003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_8003]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_8003_diff (x k : Nat) : compute_fibonacci_matrix_8003 (x + k) - compute_fibonacci_matrix_8003 x = k * 8003 := by
  dsimp [compute_fibonacci_matrix_8003]
  omega

#guard compute_fibonacci_matrix_8003 0 == 8003
#guard compute_fibonacci_matrix_8003 1 == 16006
#guard compute_fibonacci_matrix_8003 2 == 24009
#eval compute_fibonacci_matrix_8003 2
