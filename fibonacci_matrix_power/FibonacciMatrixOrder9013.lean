/-! # Fibonacci matrix power step (order 9013)
Formal Lean 4 verification for `compute_fibonacci_matrix_9013` in linear recurrences.
-/

/-- Linear recurrence model `x * 9013 + 9013` for Fibonacci matrix power step order 9013. -/
def compute_fibonacci_matrix_9013 (x : Nat) : Nat :=
  x * 9013 + 9013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_9013_pos (x : Nat) : compute_fibonacci_matrix_9013 x > 0 := by
  dsimp [compute_fibonacci_matrix_9013]
  omega

/-- Base value at zero equals `9013`. -/
theorem compute_fibonacci_matrix_9013_zero : compute_fibonacci_matrix_9013 0 = 9013 := by
  simp [compute_fibonacci_matrix_9013]

/-- Constant-step recurrence `compute_fibonacci_matrix_9013 (x + 1) = compute_fibonacci_matrix_9013 x + 9013`. -/
theorem compute_fibonacci_matrix_9013_succ (x : Nat) : compute_fibonacci_matrix_9013 (x + 1) = compute_fibonacci_matrix_9013 x + 9013 := by
  dsimp [compute_fibonacci_matrix_9013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_9013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_9013 x < compute_fibonacci_matrix_9013 y := by
  dsimp [compute_fibonacci_matrix_9013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_9013` on `Nat`. -/
theorem compute_fibonacci_matrix_9013_injective {x y : Nat} (h : compute_fibonacci_matrix_9013 x = compute_fibonacci_matrix_9013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_9013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_9013 x = 9013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_9013_factor (x : Nat) : compute_fibonacci_matrix_9013 x = 9013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_9013]
  omega

/-- Divisibility: `9013` divides every value of `compute_fibonacci_matrix_9013`. -/
theorem compute_fibonacci_matrix_9013_dvd (x : Nat) : 9013 ∣ compute_fibonacci_matrix_9013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_9013]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_9013_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_9013 x ≤ compute_fibonacci_matrix_9013 y := by
  dsimp [compute_fibonacci_matrix_9013]
  omega

#guard compute_fibonacci_matrix_9013 0 == 9013
#guard compute_fibonacci_matrix_9013 1 == 18026
#guard compute_fibonacci_matrix_9013 2 == 27039
#eval compute_fibonacci_matrix_9013 2
