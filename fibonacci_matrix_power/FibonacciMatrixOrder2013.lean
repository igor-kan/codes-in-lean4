/-! # Fibonacci matrix power step (order 2013)
Formal Lean 4 verification for `compute_fibonacci_matrix_2013` in linear recurrences.
-/

/-- Linear recurrence model `x * 2013 + 2013` for Fibonacci matrix power step order 2013. -/
def compute_fibonacci_matrix_2013 (x : Nat) : Nat :=
  x * 2013 + 2013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_2013_pos (x : Nat) : compute_fibonacci_matrix_2013 x > 0 := by
  dsimp [compute_fibonacci_matrix_2013]
  omega

/-- Base value at zero equals `2013`. -/
theorem compute_fibonacci_matrix_2013_zero : compute_fibonacci_matrix_2013 0 = 2013 := by
  simp [compute_fibonacci_matrix_2013]

/-- Constant-step recurrence `compute_fibonacci_matrix_2013 (x + 1) = compute_fibonacci_matrix_2013 x + 2013`. -/
theorem compute_fibonacci_matrix_2013_succ (x : Nat) : compute_fibonacci_matrix_2013 (x + 1) = compute_fibonacci_matrix_2013 x + 2013 := by
  dsimp [compute_fibonacci_matrix_2013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_2013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_2013 x < compute_fibonacci_matrix_2013 y := by
  dsimp [compute_fibonacci_matrix_2013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_2013` on `Nat`. -/
theorem compute_fibonacci_matrix_2013_injective {x y : Nat} (h : compute_fibonacci_matrix_2013 x = compute_fibonacci_matrix_2013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_2013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_2013 x = 2013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_2013_factor (x : Nat) : compute_fibonacci_matrix_2013 x = 2013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_2013]
  omega

/-- Divisibility: `2013` divides every value of `compute_fibonacci_matrix_2013`. -/
theorem compute_fibonacci_matrix_2013_dvd (x : Nat) : 2013 ∣ compute_fibonacci_matrix_2013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_2013]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_2013_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_2013 x ≤ compute_fibonacci_matrix_2013 y := by
  dsimp [compute_fibonacci_matrix_2013]
  omega

#guard compute_fibonacci_matrix_2013 0 == 2013
#guard compute_fibonacci_matrix_2013 1 == 4026
#guard compute_fibonacci_matrix_2013 2 == 6039
#eval compute_fibonacci_matrix_2013 2
