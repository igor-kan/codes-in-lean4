/-! # Fibonacci matrix power step (order 4018)
Formal Lean 4 verification for `compute_fibonacci_matrix_4018` in linear recurrences.
-/

/-- Linear recurrence model `x * 4018 + 4018` for Fibonacci matrix power step order 4018. -/
def compute_fibonacci_matrix_4018 (x : Nat) : Nat :=
  x * 4018 + 4018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_4018_pos (x : Nat) : compute_fibonacci_matrix_4018 x > 0 := by
  dsimp [compute_fibonacci_matrix_4018]
  omega

/-- Base value at zero equals `4018`. -/
theorem compute_fibonacci_matrix_4018_zero : compute_fibonacci_matrix_4018 0 = 4018 := by
  simp [compute_fibonacci_matrix_4018]

/-- Constant-step recurrence `compute_fibonacci_matrix_4018 (x + 1) = compute_fibonacci_matrix_4018 x + 4018`. -/
theorem compute_fibonacci_matrix_4018_succ (x : Nat) : compute_fibonacci_matrix_4018 (x + 1) = compute_fibonacci_matrix_4018 x + 4018 := by
  dsimp [compute_fibonacci_matrix_4018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_4018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_4018 x < compute_fibonacci_matrix_4018 y := by
  dsimp [compute_fibonacci_matrix_4018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_4018` on `Nat`. -/
theorem compute_fibonacci_matrix_4018_injective {x y : Nat} (h : compute_fibonacci_matrix_4018 x = compute_fibonacci_matrix_4018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_4018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_4018 x = 4018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_4018_factor (x : Nat) : compute_fibonacci_matrix_4018 x = 4018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_4018]
  omega

/-- Divisibility: `4018` divides every value of `compute_fibonacci_matrix_4018`. -/
theorem compute_fibonacci_matrix_4018_dvd (x : Nat) : 4018 ∣ compute_fibonacci_matrix_4018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_4018]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_4018_diff (x k : Nat) : compute_fibonacci_matrix_4018 (x + k) - compute_fibonacci_matrix_4018 x = k * 4018 := by
  dsimp [compute_fibonacci_matrix_4018]
  omega

#guard compute_fibonacci_matrix_4018 0 == 4018
#guard compute_fibonacci_matrix_4018 1 == 8036
#guard compute_fibonacci_matrix_4018 2 == 12054
#eval compute_fibonacci_matrix_4018 2
