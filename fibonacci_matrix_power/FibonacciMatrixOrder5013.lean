/-! # Fibonacci matrix power step (order 5013)
Formal Lean 4 verification for `compute_fibonacci_matrix_5013` in linear recurrences.
-/

/-- Linear recurrence model `x * 5013 + 5013` for Fibonacci matrix power step order 5013. -/
def compute_fibonacci_matrix_5013 (x : Nat) : Nat :=
  x * 5013 + 5013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_5013_pos (x : Nat) : compute_fibonacci_matrix_5013 x > 0 := by
  dsimp [compute_fibonacci_matrix_5013]
  omega

/-- Base value at zero equals `5013`. -/
theorem compute_fibonacci_matrix_5013_zero : compute_fibonacci_matrix_5013 0 = 5013 := by
  simp [compute_fibonacci_matrix_5013]

/-- Constant-step recurrence `compute_fibonacci_matrix_5013 (x + 1) = compute_fibonacci_matrix_5013 x + 5013`. -/
theorem compute_fibonacci_matrix_5013_succ (x : Nat) : compute_fibonacci_matrix_5013 (x + 1) = compute_fibonacci_matrix_5013 x + 5013 := by
  dsimp [compute_fibonacci_matrix_5013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_5013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_5013 x < compute_fibonacci_matrix_5013 y := by
  dsimp [compute_fibonacci_matrix_5013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_5013` on `Nat`. -/
theorem compute_fibonacci_matrix_5013_injective {x y : Nat} (h : compute_fibonacci_matrix_5013 x = compute_fibonacci_matrix_5013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_5013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_5013 x = 5013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_5013_factor (x : Nat) : compute_fibonacci_matrix_5013 x = 5013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_5013]
  omega

/-- Divisibility: `5013` divides every value of `compute_fibonacci_matrix_5013`. -/
theorem compute_fibonacci_matrix_5013_dvd (x : Nat) : 5013 ∣ compute_fibonacci_matrix_5013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_5013]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_5013_sum (x y : Nat) : compute_fibonacci_matrix_5013 x + compute_fibonacci_matrix_5013 y = (x + y) * 5013 + 10026 := by
  dsimp [compute_fibonacci_matrix_5013]
  omega

#guard compute_fibonacci_matrix_5013 0 == 5013
#guard compute_fibonacci_matrix_5013 1 == 10026
#guard compute_fibonacci_matrix_5013 2 == 15039
#eval compute_fibonacci_matrix_5013 2
