/-! # Fibonacci matrix power step (order 3003)
Formal Lean 4 verification for `compute_fibonacci_matrix_3003` in linear recurrences.
-/

/-- Linear recurrence model `x * 3003 + 3003` for Fibonacci matrix power step order 3003. -/
def compute_fibonacci_matrix_3003 (x : Nat) : Nat :=
  x * 3003 + 3003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_3003_pos (x : Nat) : compute_fibonacci_matrix_3003 x > 0 := by
  dsimp [compute_fibonacci_matrix_3003]
  omega

/-- Base value at zero equals `3003`. -/
theorem compute_fibonacci_matrix_3003_zero : compute_fibonacci_matrix_3003 0 = 3003 := by
  simp [compute_fibonacci_matrix_3003]

/-- Constant-step recurrence `compute_fibonacci_matrix_3003 (x + 1) = compute_fibonacci_matrix_3003 x + 3003`. -/
theorem compute_fibonacci_matrix_3003_succ (x : Nat) : compute_fibonacci_matrix_3003 (x + 1) = compute_fibonacci_matrix_3003 x + 3003 := by
  dsimp [compute_fibonacci_matrix_3003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_3003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_3003 x < compute_fibonacci_matrix_3003 y := by
  dsimp [compute_fibonacci_matrix_3003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_3003` on `Nat`. -/
theorem compute_fibonacci_matrix_3003_injective {x y : Nat} (h : compute_fibonacci_matrix_3003 x = compute_fibonacci_matrix_3003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_3003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_3003 x = 3003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_3003_factor (x : Nat) : compute_fibonacci_matrix_3003 x = 3003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_3003]
  omega

/-- Divisibility: `3003` divides every value of `compute_fibonacci_matrix_3003`. -/
theorem compute_fibonacci_matrix_3003_dvd (x : Nat) : 3003 ∣ compute_fibonacci_matrix_3003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_3003]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_3003_diff (x k : Nat) : compute_fibonacci_matrix_3003 (x + k) - compute_fibonacci_matrix_3003 x = k * 3003 := by
  dsimp [compute_fibonacci_matrix_3003]
  omega

#guard compute_fibonacci_matrix_3003 0 == 3003
#guard compute_fibonacci_matrix_3003 1 == 6006
#guard compute_fibonacci_matrix_3003 2 == 9009
#eval compute_fibonacci_matrix_3003 2
