/-! # Fibonacci matrix power step (order 14023)
Formal Lean 4 verification for `compute_fibonacci_matrix_14023` in linear recurrences.
-/

/-- Linear recurrence model `x * 14023 + 14023` for Fibonacci matrix power step order 14023. -/
def compute_fibonacci_matrix_14023 (x : Nat) : Nat :=
  x * 14023 + 14023

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_14023_pos (x : Nat) : compute_fibonacci_matrix_14023 x > 0 := by
  dsimp [compute_fibonacci_matrix_14023]
  omega

/-- Base value at zero equals `14023`. -/
theorem compute_fibonacci_matrix_14023_zero : compute_fibonacci_matrix_14023 0 = 14023 := by
  simp [compute_fibonacci_matrix_14023]

/-- Constant-step recurrence `compute_fibonacci_matrix_14023 (x + 1) = compute_fibonacci_matrix_14023 x + 14023`. -/
theorem compute_fibonacci_matrix_14023_succ (x : Nat) : compute_fibonacci_matrix_14023 (x + 1) = compute_fibonacci_matrix_14023 x + 14023 := by
  dsimp [compute_fibonacci_matrix_14023]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_14023_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_14023 x < compute_fibonacci_matrix_14023 y := by
  dsimp [compute_fibonacci_matrix_14023]
  omega

/-- Injectivity of `compute_fibonacci_matrix_14023` on `Nat`. -/
theorem compute_fibonacci_matrix_14023_injective {x y : Nat} (h : compute_fibonacci_matrix_14023 x = compute_fibonacci_matrix_14023 y) : x = y := by
  dsimp [compute_fibonacci_matrix_14023] at h
  omega

/-- Factorization `compute_fibonacci_matrix_14023 x = 14023 * (x + 1)`. -/
theorem compute_fibonacci_matrix_14023_factor (x : Nat) : compute_fibonacci_matrix_14023 x = 14023 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_14023]
  omega

/-- Divisibility: `14023` divides every value of `compute_fibonacci_matrix_14023`. -/
theorem compute_fibonacci_matrix_14023_dvd (x : Nat) : 14023 ∣ compute_fibonacci_matrix_14023 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_14023]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_14023_diff (x k : Nat) : compute_fibonacci_matrix_14023 (x + k) - compute_fibonacci_matrix_14023 x = k * 14023 := by
  dsimp [compute_fibonacci_matrix_14023]
  omega

#guard compute_fibonacci_matrix_14023 0 == 14023
#guard compute_fibonacci_matrix_14023 1 == 28046
#guard compute_fibonacci_matrix_14023 2 == 42069
#eval compute_fibonacci_matrix_14023 2
