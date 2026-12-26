/-! # Fibonacci matrix power step (order 14013)
Formal Lean 4 verification for `compute_fibonacci_matrix_14013` in linear recurrences.
-/

/-- Linear recurrence model `x * 14013 + 14013` for Fibonacci matrix power step order 14013. -/
def compute_fibonacci_matrix_14013 (x : Nat) : Nat :=
  x * 14013 + 14013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_14013_pos (x : Nat) : compute_fibonacci_matrix_14013 x > 0 := by
  dsimp [compute_fibonacci_matrix_14013]
  omega

/-- Base value at zero equals `14013`. -/
theorem compute_fibonacci_matrix_14013_zero : compute_fibonacci_matrix_14013 0 = 14013 := by
  simp [compute_fibonacci_matrix_14013]

/-- Constant-step recurrence `compute_fibonacci_matrix_14013 (x + 1) = compute_fibonacci_matrix_14013 x + 14013`. -/
theorem compute_fibonacci_matrix_14013_succ (x : Nat) : compute_fibonacci_matrix_14013 (x + 1) = compute_fibonacci_matrix_14013 x + 14013 := by
  dsimp [compute_fibonacci_matrix_14013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_14013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_14013 x < compute_fibonacci_matrix_14013 y := by
  dsimp [compute_fibonacci_matrix_14013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_14013` on `Nat`. -/
theorem compute_fibonacci_matrix_14013_injective {x y : Nat} (h : compute_fibonacci_matrix_14013 x = compute_fibonacci_matrix_14013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_14013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_14013 x = 14013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_14013_factor (x : Nat) : compute_fibonacci_matrix_14013 x = 14013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_14013]
  omega

/-- Divisibility: `14013` divides every value of `compute_fibonacci_matrix_14013`. -/
theorem compute_fibonacci_matrix_14013_dvd (x : Nat) : 14013 ∣ compute_fibonacci_matrix_14013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_14013]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_14013_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_14013 x ≤ compute_fibonacci_matrix_14013 y := by
  dsimp [compute_fibonacci_matrix_14013]
  omega

#guard compute_fibonacci_matrix_14013 0 == 14013
#guard compute_fibonacci_matrix_14013 1 == 28026
#guard compute_fibonacci_matrix_14013 2 == 42039
#eval compute_fibonacci_matrix_14013 2
