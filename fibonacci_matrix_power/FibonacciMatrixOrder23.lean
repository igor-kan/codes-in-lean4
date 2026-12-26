/-! # Fibonacci matrix power step (order 23)
Formal Lean 4 verification for `compute_fibonacci_matrix_23` in linear recurrences.
-/

/-- Linear recurrence model `x * 23 + 23` for Fibonacci matrix power step order 23. -/
def compute_fibonacci_matrix_23 (x : Nat) : Nat :=
  x * 23 + 23

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_23_pos (x : Nat) : compute_fibonacci_matrix_23 x > 0 := by
  dsimp [compute_fibonacci_matrix_23]
  omega

/-- Base value at zero equals `23`. -/
theorem compute_fibonacci_matrix_23_zero : compute_fibonacci_matrix_23 0 = 23 := by
  simp [compute_fibonacci_matrix_23]

/-- Constant-step recurrence `compute_fibonacci_matrix_23 (x + 1) = compute_fibonacci_matrix_23 x + 23`. -/
theorem compute_fibonacci_matrix_23_succ (x : Nat) : compute_fibonacci_matrix_23 (x + 1) = compute_fibonacci_matrix_23 x + 23 := by
  dsimp [compute_fibonacci_matrix_23]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_23_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_23 x < compute_fibonacci_matrix_23 y := by
  dsimp [compute_fibonacci_matrix_23]
  omega

/-- Injectivity of `compute_fibonacci_matrix_23` on `Nat`. -/
theorem compute_fibonacci_matrix_23_injective {x y : Nat} (h : compute_fibonacci_matrix_23 x = compute_fibonacci_matrix_23 y) : x = y := by
  dsimp [compute_fibonacci_matrix_23] at h
  omega

/-- Factorization `compute_fibonacci_matrix_23 x = 23 * (x + 1)`. -/
theorem compute_fibonacci_matrix_23_factor (x : Nat) : compute_fibonacci_matrix_23 x = 23 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_23]
  omega

/-- Divisibility: `23` divides every value of `compute_fibonacci_matrix_23`. -/
theorem compute_fibonacci_matrix_23_dvd (x : Nat) : 23 ∣ compute_fibonacci_matrix_23 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_23]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_23_diff (x k : Nat) : compute_fibonacci_matrix_23 (x + k) - compute_fibonacci_matrix_23 x = k * 23 := by
  dsimp [compute_fibonacci_matrix_23]
  omega

#guard compute_fibonacci_matrix_23 0 == 23
#guard compute_fibonacci_matrix_23 1 == 46
#guard compute_fibonacci_matrix_23 2 == 69
#eval compute_fibonacci_matrix_23 2
