/-! # Fibonacci matrix power step (order 12018)
Formal Lean 4 verification for `compute_fibonacci_matrix_12018` in linear recurrences.
-/

/-- Linear recurrence model `x * 12018 + 12018` for Fibonacci matrix power step order 12018. -/
def compute_fibonacci_matrix_12018 (x : Nat) : Nat :=
  x * 12018 + 12018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_12018_pos (x : Nat) : compute_fibonacci_matrix_12018 x > 0 := by
  dsimp [compute_fibonacci_matrix_12018]
  omega

/-- Base value at zero equals `12018`. -/
theorem compute_fibonacci_matrix_12018_zero : compute_fibonacci_matrix_12018 0 = 12018 := by
  simp [compute_fibonacci_matrix_12018]

/-- Constant-step recurrence `compute_fibonacci_matrix_12018 (x + 1) = compute_fibonacci_matrix_12018 x + 12018`. -/
theorem compute_fibonacci_matrix_12018_succ (x : Nat) : compute_fibonacci_matrix_12018 (x + 1) = compute_fibonacci_matrix_12018 x + 12018 := by
  dsimp [compute_fibonacci_matrix_12018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_12018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_12018 x < compute_fibonacci_matrix_12018 y := by
  dsimp [compute_fibonacci_matrix_12018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_12018` on `Nat`. -/
theorem compute_fibonacci_matrix_12018_injective {x y : Nat} (h : compute_fibonacci_matrix_12018 x = compute_fibonacci_matrix_12018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_12018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_12018 x = 12018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_12018_factor (x : Nat) : compute_fibonacci_matrix_12018 x = 12018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_12018]
  omega

/-- Divisibility: `12018` divides every value of `compute_fibonacci_matrix_12018`. -/
theorem compute_fibonacci_matrix_12018_dvd (x : Nat) : 12018 ∣ compute_fibonacci_matrix_12018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_12018]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_12018_diff (x k : Nat) : compute_fibonacci_matrix_12018 (x + k) - compute_fibonacci_matrix_12018 x = k * 12018 := by
  dsimp [compute_fibonacci_matrix_12018]
  omega

#guard compute_fibonacci_matrix_12018 0 == 12018
#guard compute_fibonacci_matrix_12018 1 == 24036
#guard compute_fibonacci_matrix_12018 2 == 36054
#eval compute_fibonacci_matrix_12018 2
