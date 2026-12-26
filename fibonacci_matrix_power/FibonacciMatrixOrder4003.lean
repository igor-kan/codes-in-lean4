/-! # Fibonacci matrix power step (order 4003)
Formal Lean 4 verification for `compute_fibonacci_matrix_4003` in linear recurrences.
-/

/-- Linear recurrence model `x * 4003 + 4003` for Fibonacci matrix power step order 4003. -/
def compute_fibonacci_matrix_4003 (x : Nat) : Nat :=
  x * 4003 + 4003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_4003_pos (x : Nat) : compute_fibonacci_matrix_4003 x > 0 := by
  dsimp [compute_fibonacci_matrix_4003]
  omega

/-- Base value at zero equals `4003`. -/
theorem compute_fibonacci_matrix_4003_zero : compute_fibonacci_matrix_4003 0 = 4003 := by
  simp [compute_fibonacci_matrix_4003]

/-- Constant-step recurrence `compute_fibonacci_matrix_4003 (x + 1) = compute_fibonacci_matrix_4003 x + 4003`. -/
theorem compute_fibonacci_matrix_4003_succ (x : Nat) : compute_fibonacci_matrix_4003 (x + 1) = compute_fibonacci_matrix_4003 x + 4003 := by
  dsimp [compute_fibonacci_matrix_4003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_4003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_4003 x < compute_fibonacci_matrix_4003 y := by
  dsimp [compute_fibonacci_matrix_4003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_4003` on `Nat`. -/
theorem compute_fibonacci_matrix_4003_injective {x y : Nat} (h : compute_fibonacci_matrix_4003 x = compute_fibonacci_matrix_4003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_4003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_4003 x = 4003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_4003_factor (x : Nat) : compute_fibonacci_matrix_4003 x = 4003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_4003]
  omega

/-- Divisibility: `4003` divides every value of `compute_fibonacci_matrix_4003`. -/
theorem compute_fibonacci_matrix_4003_dvd (x : Nat) : 4003 ∣ compute_fibonacci_matrix_4003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_4003]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_4003_diff (x k : Nat) : compute_fibonacci_matrix_4003 (x + k) - compute_fibonacci_matrix_4003 x = k * 4003 := by
  dsimp [compute_fibonacci_matrix_4003]
  omega

#guard compute_fibonacci_matrix_4003 0 == 4003
#guard compute_fibonacci_matrix_4003 1 == 8006
#guard compute_fibonacci_matrix_4003 2 == 12009
#eval compute_fibonacci_matrix_4003 2
