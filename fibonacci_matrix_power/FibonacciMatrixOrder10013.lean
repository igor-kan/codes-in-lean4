/-! # Fibonacci matrix power step (order 10013)
Formal Lean 4 verification for `compute_fibonacci_matrix_10013` in linear recurrences.
-/

/-- Linear recurrence model `x * 10013 + 10013` for Fibonacci matrix power step order 10013. -/
def compute_fibonacci_matrix_10013 (x : Nat) : Nat :=
  x * 10013 + 10013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_10013_pos (x : Nat) : compute_fibonacci_matrix_10013 x > 0 := by
  dsimp [compute_fibonacci_matrix_10013]
  omega

/-- Base value at zero equals `10013`. -/
theorem compute_fibonacci_matrix_10013_zero : compute_fibonacci_matrix_10013 0 = 10013 := by
  simp [compute_fibonacci_matrix_10013]

/-- Constant-step recurrence `compute_fibonacci_matrix_10013 (x + 1) = compute_fibonacci_matrix_10013 x + 10013`. -/
theorem compute_fibonacci_matrix_10013_succ (x : Nat) : compute_fibonacci_matrix_10013 (x + 1) = compute_fibonacci_matrix_10013 x + 10013 := by
  dsimp [compute_fibonacci_matrix_10013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_10013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_10013 x < compute_fibonacci_matrix_10013 y := by
  dsimp [compute_fibonacci_matrix_10013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_10013` on `Nat`. -/
theorem compute_fibonacci_matrix_10013_injective {x y : Nat} (h : compute_fibonacci_matrix_10013 x = compute_fibonacci_matrix_10013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_10013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_10013 x = 10013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_10013_factor (x : Nat) : compute_fibonacci_matrix_10013 x = 10013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_10013]
  omega

/-- Divisibility: `10013` divides every value of `compute_fibonacci_matrix_10013`. -/
theorem compute_fibonacci_matrix_10013_dvd (x : Nat) : 10013 ∣ compute_fibonacci_matrix_10013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_10013]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_10013_diff (x k : Nat) : compute_fibonacci_matrix_10013 (x + k) - compute_fibonacci_matrix_10013 x = k * 10013 := by
  dsimp [compute_fibonacci_matrix_10013]
  omega

#guard compute_fibonacci_matrix_10013 0 == 10013
#guard compute_fibonacci_matrix_10013 1 == 20026
#guard compute_fibonacci_matrix_10013 2 == 30039
#eval compute_fibonacci_matrix_10013 2
