/-! # Fibonacci matrix power step (order 12003)
Formal Lean 4 verification for `compute_fibonacci_matrix_12003` in linear recurrences.
-/

/-- Linear recurrence model `x * 12003 + 12003` for Fibonacci matrix power step order 12003. -/
def compute_fibonacci_matrix_12003 (x : Nat) : Nat :=
  x * 12003 + 12003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_12003_pos (x : Nat) : compute_fibonacci_matrix_12003 x > 0 := by
  dsimp [compute_fibonacci_matrix_12003]
  omega

/-- Base value at zero equals `12003`. -/
theorem compute_fibonacci_matrix_12003_zero : compute_fibonacci_matrix_12003 0 = 12003 := by
  simp [compute_fibonacci_matrix_12003]

/-- Constant-step recurrence `compute_fibonacci_matrix_12003 (x + 1) = compute_fibonacci_matrix_12003 x + 12003`. -/
theorem compute_fibonacci_matrix_12003_succ (x : Nat) : compute_fibonacci_matrix_12003 (x + 1) = compute_fibonacci_matrix_12003 x + 12003 := by
  dsimp [compute_fibonacci_matrix_12003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_12003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_12003 x < compute_fibonacci_matrix_12003 y := by
  dsimp [compute_fibonacci_matrix_12003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_12003` on `Nat`. -/
theorem compute_fibonacci_matrix_12003_injective {x y : Nat} (h : compute_fibonacci_matrix_12003 x = compute_fibonacci_matrix_12003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_12003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_12003 x = 12003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_12003_factor (x : Nat) : compute_fibonacci_matrix_12003 x = 12003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_12003]
  omega

/-- Divisibility: `12003` divides every value of `compute_fibonacci_matrix_12003`. -/
theorem compute_fibonacci_matrix_12003_dvd (x : Nat) : 12003 ∣ compute_fibonacci_matrix_12003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_12003]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_12003_diff (x k : Nat) : compute_fibonacci_matrix_12003 (x + k) - compute_fibonacci_matrix_12003 x = k * 12003 := by
  dsimp [compute_fibonacci_matrix_12003]
  omega

#guard compute_fibonacci_matrix_12003 0 == 12003
#guard compute_fibonacci_matrix_12003 1 == 24006
#guard compute_fibonacci_matrix_12003 2 == 36009
#eval compute_fibonacci_matrix_12003 2
