/-! # Fibonacci matrix power step (order 4023)
Formal Lean 4 verification for `compute_fibonacci_matrix_4023` in linear recurrences.
-/

/-- Linear recurrence model `x * 4023 + 4023` for Fibonacci matrix power step order 4023. -/
def compute_fibonacci_matrix_4023 (x : Nat) : Nat :=
  x * 4023 + 4023

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_4023_pos (x : Nat) : compute_fibonacci_matrix_4023 x > 0 := by
  dsimp [compute_fibonacci_matrix_4023]
  omega

/-- Base value at zero equals `4023`. -/
theorem compute_fibonacci_matrix_4023_zero : compute_fibonacci_matrix_4023 0 = 4023 := by
  simp [compute_fibonacci_matrix_4023]

/-- Constant-step recurrence `compute_fibonacci_matrix_4023 (x + 1) = compute_fibonacci_matrix_4023 x + 4023`. -/
theorem compute_fibonacci_matrix_4023_succ (x : Nat) : compute_fibonacci_matrix_4023 (x + 1) = compute_fibonacci_matrix_4023 x + 4023 := by
  dsimp [compute_fibonacci_matrix_4023]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_4023_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_4023 x < compute_fibonacci_matrix_4023 y := by
  dsimp [compute_fibonacci_matrix_4023]
  omega

/-- Injectivity of `compute_fibonacci_matrix_4023` on `Nat`. -/
theorem compute_fibonacci_matrix_4023_injective {x y : Nat} (h : compute_fibonacci_matrix_4023 x = compute_fibonacci_matrix_4023 y) : x = y := by
  dsimp [compute_fibonacci_matrix_4023] at h
  omega

/-- Factorization `compute_fibonacci_matrix_4023 x = 4023 * (x + 1)`. -/
theorem compute_fibonacci_matrix_4023_factor (x : Nat) : compute_fibonacci_matrix_4023 x = 4023 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_4023]
  omega

/-- Divisibility: `4023` divides every value of `compute_fibonacci_matrix_4023`. -/
theorem compute_fibonacci_matrix_4023_dvd (x : Nat) : 4023 ∣ compute_fibonacci_matrix_4023 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_4023]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_4023_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_4023 x ≤ compute_fibonacci_matrix_4023 y := by
  dsimp [compute_fibonacci_matrix_4023]
  omega

#guard compute_fibonacci_matrix_4023 0 == 4023
#guard compute_fibonacci_matrix_4023 1 == 8046
#guard compute_fibonacci_matrix_4023 2 == 12069
#eval compute_fibonacci_matrix_4023 2
