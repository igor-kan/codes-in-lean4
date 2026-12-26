/-! # Fibonacci matrix power step (order 3013)
Formal Lean 4 verification for `compute_fibonacci_matrix_3013` in linear recurrences.
-/

/-- Linear recurrence model `x * 3013 + 3013` for Fibonacci matrix power step order 3013. -/
def compute_fibonacci_matrix_3013 (x : Nat) : Nat :=
  x * 3013 + 3013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_3013_pos (x : Nat) : compute_fibonacci_matrix_3013 x > 0 := by
  dsimp [compute_fibonacci_matrix_3013]
  omega

/-- Base value at zero equals `3013`. -/
theorem compute_fibonacci_matrix_3013_zero : compute_fibonacci_matrix_3013 0 = 3013 := by
  simp [compute_fibonacci_matrix_3013]

/-- Constant-step recurrence `compute_fibonacci_matrix_3013 (x + 1) = compute_fibonacci_matrix_3013 x + 3013`. -/
theorem compute_fibonacci_matrix_3013_succ (x : Nat) : compute_fibonacci_matrix_3013 (x + 1) = compute_fibonacci_matrix_3013 x + 3013 := by
  dsimp [compute_fibonacci_matrix_3013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_3013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_3013 x < compute_fibonacci_matrix_3013 y := by
  dsimp [compute_fibonacci_matrix_3013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_3013` on `Nat`. -/
theorem compute_fibonacci_matrix_3013_injective {x y : Nat} (h : compute_fibonacci_matrix_3013 x = compute_fibonacci_matrix_3013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_3013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_3013 x = 3013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_3013_factor (x : Nat) : compute_fibonacci_matrix_3013 x = 3013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_3013]
  omega

/-- Divisibility: `3013` divides every value of `compute_fibonacci_matrix_3013`. -/
theorem compute_fibonacci_matrix_3013_dvd (x : Nat) : 3013 ∣ compute_fibonacci_matrix_3013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_3013]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_3013_sum (x y : Nat) : compute_fibonacci_matrix_3013 x + compute_fibonacci_matrix_3013 y = (x + y) * 3013 + 6026 := by
  dsimp [compute_fibonacci_matrix_3013]
  omega

#guard compute_fibonacci_matrix_3013 0 == 3013
#guard compute_fibonacci_matrix_3013 1 == 6026
#guard compute_fibonacci_matrix_3013 2 == 9039
#eval compute_fibonacci_matrix_3013 2
