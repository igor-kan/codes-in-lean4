/-! # Fibonacci matrix power step (order 5018)
Formal Lean 4 verification for `compute_fibonacci_matrix_5018` in linear recurrences.
-/

/-- Linear recurrence model `x * 5018 + 5018` for Fibonacci matrix power step order 5018. -/
def compute_fibonacci_matrix_5018 (x : Nat) : Nat :=
  x * 5018 + 5018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_5018_pos (x : Nat) : compute_fibonacci_matrix_5018 x > 0 := by
  dsimp [compute_fibonacci_matrix_5018]
  omega

/-- Base value at zero equals `5018`. -/
theorem compute_fibonacci_matrix_5018_zero : compute_fibonacci_matrix_5018 0 = 5018 := by
  simp [compute_fibonacci_matrix_5018]

/-- Constant-step recurrence `compute_fibonacci_matrix_5018 (x + 1) = compute_fibonacci_matrix_5018 x + 5018`. -/
theorem compute_fibonacci_matrix_5018_succ (x : Nat) : compute_fibonacci_matrix_5018 (x + 1) = compute_fibonacci_matrix_5018 x + 5018 := by
  dsimp [compute_fibonacci_matrix_5018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_5018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_5018 x < compute_fibonacci_matrix_5018 y := by
  dsimp [compute_fibonacci_matrix_5018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_5018` on `Nat`. -/
theorem compute_fibonacci_matrix_5018_injective {x y : Nat} (h : compute_fibonacci_matrix_5018 x = compute_fibonacci_matrix_5018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_5018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_5018 x = 5018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_5018_factor (x : Nat) : compute_fibonacci_matrix_5018 x = 5018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_5018]
  omega

/-- Divisibility: `5018` divides every value of `compute_fibonacci_matrix_5018`. -/
theorem compute_fibonacci_matrix_5018_dvd (x : Nat) : 5018 ∣ compute_fibonacci_matrix_5018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_5018]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_5018_diff (x k : Nat) : compute_fibonacci_matrix_5018 (x + k) - compute_fibonacci_matrix_5018 x = k * 5018 := by
  dsimp [compute_fibonacci_matrix_5018]
  omega

#guard compute_fibonacci_matrix_5018 0 == 5018
#guard compute_fibonacci_matrix_5018 1 == 10036
#guard compute_fibonacci_matrix_5018 2 == 15054
#eval compute_fibonacci_matrix_5018 2
