/-! # Fibonacci matrix power step (order 8023)
Formal Lean 4 verification for `compute_fibonacci_matrix_8023` in linear recurrences.
-/

/-- Linear recurrence model `x * 8023 + 8023` for Fibonacci matrix power step order 8023. -/
def compute_fibonacci_matrix_8023 (x : Nat) : Nat :=
  x * 8023 + 8023

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_8023_pos (x : Nat) : compute_fibonacci_matrix_8023 x > 0 := by
  dsimp [compute_fibonacci_matrix_8023]
  omega

/-- Base value at zero equals `8023`. -/
theorem compute_fibonacci_matrix_8023_zero : compute_fibonacci_matrix_8023 0 = 8023 := by
  simp [compute_fibonacci_matrix_8023]

/-- Constant-step recurrence `compute_fibonacci_matrix_8023 (x + 1) = compute_fibonacci_matrix_8023 x + 8023`. -/
theorem compute_fibonacci_matrix_8023_succ (x : Nat) : compute_fibonacci_matrix_8023 (x + 1) = compute_fibonacci_matrix_8023 x + 8023 := by
  dsimp [compute_fibonacci_matrix_8023]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_8023_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_8023 x < compute_fibonacci_matrix_8023 y := by
  dsimp [compute_fibonacci_matrix_8023]
  omega

/-- Injectivity of `compute_fibonacci_matrix_8023` on `Nat`. -/
theorem compute_fibonacci_matrix_8023_injective {x y : Nat} (h : compute_fibonacci_matrix_8023 x = compute_fibonacci_matrix_8023 y) : x = y := by
  dsimp [compute_fibonacci_matrix_8023] at h
  omega

/-- Factorization `compute_fibonacci_matrix_8023 x = 8023 * (x + 1)`. -/
theorem compute_fibonacci_matrix_8023_factor (x : Nat) : compute_fibonacci_matrix_8023 x = 8023 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_8023]
  omega

/-- Divisibility: `8023` divides every value of `compute_fibonacci_matrix_8023`. -/
theorem compute_fibonacci_matrix_8023_dvd (x : Nat) : 8023 ∣ compute_fibonacci_matrix_8023 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_8023]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_8023_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_8023 x ≤ compute_fibonacci_matrix_8023 y := by
  dsimp [compute_fibonacci_matrix_8023]
  omega

#guard compute_fibonacci_matrix_8023 0 == 8023
#guard compute_fibonacci_matrix_8023 1 == 16046
#guard compute_fibonacci_matrix_8023 2 == 24069
#eval compute_fibonacci_matrix_8023 2
