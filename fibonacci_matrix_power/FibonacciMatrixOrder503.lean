/-! # Fibonacci matrix power step (order 503)
Formal Lean 4 verification for `compute_fibonacci_matrix_503` in linear recurrences.
-/

/-- Linear recurrence model `x * 503 + 503` for Fibonacci matrix power step order 503. -/
def compute_fibonacci_matrix_503 (x : Nat) : Nat :=
  x * 503 + 503

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_503_pos (x : Nat) : compute_fibonacci_matrix_503 x > 0 := by
  dsimp [compute_fibonacci_matrix_503]
  omega

/-- Base value at zero equals `503`. -/
theorem compute_fibonacci_matrix_503_zero : compute_fibonacci_matrix_503 0 = 503 := by
  simp [compute_fibonacci_matrix_503]

/-- Constant-step recurrence `compute_fibonacci_matrix_503 (x + 1) = compute_fibonacci_matrix_503 x + 503`. -/
theorem compute_fibonacci_matrix_503_succ (x : Nat) : compute_fibonacci_matrix_503 (x + 1) = compute_fibonacci_matrix_503 x + 503 := by
  dsimp [compute_fibonacci_matrix_503]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_503_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_503 x < compute_fibonacci_matrix_503 y := by
  dsimp [compute_fibonacci_matrix_503]
  omega

/-- Injectivity of `compute_fibonacci_matrix_503` on `Nat`. -/
theorem compute_fibonacci_matrix_503_injective {x y : Nat} (h : compute_fibonacci_matrix_503 x = compute_fibonacci_matrix_503 y) : x = y := by
  dsimp [compute_fibonacci_matrix_503] at h
  omega

/-- Factorization `compute_fibonacci_matrix_503 x = 503 * (x + 1)`. -/
theorem compute_fibonacci_matrix_503_factor (x : Nat) : compute_fibonacci_matrix_503 x = 503 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_503]
  omega

/-- Divisibility: `503` divides every value of `compute_fibonacci_matrix_503`. -/
theorem compute_fibonacci_matrix_503_dvd (x : Nat) : 503 ∣ compute_fibonacci_matrix_503 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_503]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_503_diff (x k : Nat) : compute_fibonacci_matrix_503 (x + k) - compute_fibonacci_matrix_503 x = k * 503 := by
  dsimp [compute_fibonacci_matrix_503]
  omega

#guard compute_fibonacci_matrix_503 0 == 503
#guard compute_fibonacci_matrix_503 1 == 1006
#guard compute_fibonacci_matrix_503 2 == 1509
#eval compute_fibonacci_matrix_503 2
