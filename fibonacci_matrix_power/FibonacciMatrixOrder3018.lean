/-! # Fibonacci matrix power step (order 3018)
Formal Lean 4 verification for `compute_fibonacci_matrix_3018` in linear recurrences.
-/

/-- Linear recurrence model `x * 3018 + 3018` for Fibonacci matrix power step order 3018. -/
def compute_fibonacci_matrix_3018 (x : Nat) : Nat :=
  x * 3018 + 3018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_3018_pos (x : Nat) : compute_fibonacci_matrix_3018 x > 0 := by
  dsimp [compute_fibonacci_matrix_3018]
  omega

/-- Base value at zero equals `3018`. -/
theorem compute_fibonacci_matrix_3018_zero : compute_fibonacci_matrix_3018 0 = 3018 := by
  simp [compute_fibonacci_matrix_3018]

/-- Constant-step recurrence `compute_fibonacci_matrix_3018 (x + 1) = compute_fibonacci_matrix_3018 x + 3018`. -/
theorem compute_fibonacci_matrix_3018_succ (x : Nat) : compute_fibonacci_matrix_3018 (x + 1) = compute_fibonacci_matrix_3018 x + 3018 := by
  dsimp [compute_fibonacci_matrix_3018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_3018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_3018 x < compute_fibonacci_matrix_3018 y := by
  dsimp [compute_fibonacci_matrix_3018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_3018` on `Nat`. -/
theorem compute_fibonacci_matrix_3018_injective {x y : Nat} (h : compute_fibonacci_matrix_3018 x = compute_fibonacci_matrix_3018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_3018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_3018 x = 3018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_3018_factor (x : Nat) : compute_fibonacci_matrix_3018 x = 3018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_3018]
  omega

/-- Divisibility: `3018` divides every value of `compute_fibonacci_matrix_3018`. -/
theorem compute_fibonacci_matrix_3018_dvd (x : Nat) : 3018 ∣ compute_fibonacci_matrix_3018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_3018]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_3018_diff (x k : Nat) : compute_fibonacci_matrix_3018 (x + k) - compute_fibonacci_matrix_3018 x = k * 3018 := by
  dsimp [compute_fibonacci_matrix_3018]
  omega

#guard compute_fibonacci_matrix_3018 0 == 3018
#guard compute_fibonacci_matrix_3018 1 == 6036
#guard compute_fibonacci_matrix_3018 2 == 9054
#eval compute_fibonacci_matrix_3018 2
