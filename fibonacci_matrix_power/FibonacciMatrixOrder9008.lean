/-! # Fibonacci matrix power step (order 9008)
Formal Lean 4 verification for `compute_fibonacci_matrix_9008` in linear recurrences.
-/

/-- Linear recurrence model `x * 9008 + 9008` for Fibonacci matrix power step order 9008. -/
def compute_fibonacci_matrix_9008 (x : Nat) : Nat :=
  x * 9008 + 9008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_9008_pos (x : Nat) : compute_fibonacci_matrix_9008 x > 0 := by
  dsimp [compute_fibonacci_matrix_9008]
  omega

/-- Base value at zero equals `9008`. -/
theorem compute_fibonacci_matrix_9008_zero : compute_fibonacci_matrix_9008 0 = 9008 := by
  simp [compute_fibonacci_matrix_9008]

/-- Constant-step recurrence `compute_fibonacci_matrix_9008 (x + 1) = compute_fibonacci_matrix_9008 x + 9008`. -/
theorem compute_fibonacci_matrix_9008_succ (x : Nat) : compute_fibonacci_matrix_9008 (x + 1) = compute_fibonacci_matrix_9008 x + 9008 := by
  dsimp [compute_fibonacci_matrix_9008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_9008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_9008 x < compute_fibonacci_matrix_9008 y := by
  dsimp [compute_fibonacci_matrix_9008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_9008` on `Nat`. -/
theorem compute_fibonacci_matrix_9008_injective {x y : Nat} (h : compute_fibonacci_matrix_9008 x = compute_fibonacci_matrix_9008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_9008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_9008 x = 9008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_9008_factor (x : Nat) : compute_fibonacci_matrix_9008 x = 9008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_9008]
  omega

/-- Divisibility: `9008` divides every value of `compute_fibonacci_matrix_9008`. -/
theorem compute_fibonacci_matrix_9008_dvd (x : Nat) : 9008 ∣ compute_fibonacci_matrix_9008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_9008]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_9008_diff (x k : Nat) : compute_fibonacci_matrix_9008 (x + k) - compute_fibonacci_matrix_9008 x = k * 9008 := by
  dsimp [compute_fibonacci_matrix_9008]
  omega

#guard compute_fibonacci_matrix_9008 0 == 9008
#guard compute_fibonacci_matrix_9008 1 == 18016
#guard compute_fibonacci_matrix_9008 2 == 27024
#eval compute_fibonacci_matrix_9008 2
