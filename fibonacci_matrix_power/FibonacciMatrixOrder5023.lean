/-! # Fibonacci matrix power step (order 5023)
Formal Lean 4 verification for `compute_fibonacci_matrix_5023` in linear recurrences.
-/

/-- Linear recurrence model `x * 5023 + 5023` for Fibonacci matrix power step order 5023. -/
def compute_fibonacci_matrix_5023 (x : Nat) : Nat :=
  x * 5023 + 5023

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_5023_pos (x : Nat) : compute_fibonacci_matrix_5023 x > 0 := by
  dsimp [compute_fibonacci_matrix_5023]
  omega

/-- Base value at zero equals `5023`. -/
theorem compute_fibonacci_matrix_5023_zero : compute_fibonacci_matrix_5023 0 = 5023 := by
  simp [compute_fibonacci_matrix_5023]

/-- Constant-step recurrence `compute_fibonacci_matrix_5023 (x + 1) = compute_fibonacci_matrix_5023 x + 5023`. -/
theorem compute_fibonacci_matrix_5023_succ (x : Nat) : compute_fibonacci_matrix_5023 (x + 1) = compute_fibonacci_matrix_5023 x + 5023 := by
  dsimp [compute_fibonacci_matrix_5023]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_5023_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_5023 x < compute_fibonacci_matrix_5023 y := by
  dsimp [compute_fibonacci_matrix_5023]
  omega

/-- Injectivity of `compute_fibonacci_matrix_5023` on `Nat`. -/
theorem compute_fibonacci_matrix_5023_injective {x y : Nat} (h : compute_fibonacci_matrix_5023 x = compute_fibonacci_matrix_5023 y) : x = y := by
  dsimp [compute_fibonacci_matrix_5023] at h
  omega

/-- Factorization `compute_fibonacci_matrix_5023 x = 5023 * (x + 1)`. -/
theorem compute_fibonacci_matrix_5023_factor (x : Nat) : compute_fibonacci_matrix_5023 x = 5023 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_5023]
  omega

/-- Divisibility: `5023` divides every value of `compute_fibonacci_matrix_5023`. -/
theorem compute_fibonacci_matrix_5023_dvd (x : Nat) : 5023 ∣ compute_fibonacci_matrix_5023 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_5023]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_5023_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_5023 x ≤ compute_fibonacci_matrix_5023 y := by
  dsimp [compute_fibonacci_matrix_5023]
  omega

#guard compute_fibonacci_matrix_5023 0 == 5023
#guard compute_fibonacci_matrix_5023 1 == 10046
#guard compute_fibonacci_matrix_5023 2 == 15069
#eval compute_fibonacci_matrix_5023 2
