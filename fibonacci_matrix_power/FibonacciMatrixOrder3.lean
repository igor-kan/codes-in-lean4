/-! # Fibonacci matrix power step (order 3)
Formal Lean 4 verification for `compute_fibonacci_matrix_3` in linear recurrences.
-/

/-- Linear recurrence model `x * 3 + 3` for Fibonacci matrix power step order 3. -/
def compute_fibonacci_matrix_3 (x : Nat) : Nat :=
  x * 3 + 3

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_3_pos (x : Nat) : compute_fibonacci_matrix_3 x > 0 := by
  dsimp [compute_fibonacci_matrix_3]
  omega

/-- Base value at zero equals `3`. -/
theorem compute_fibonacci_matrix_3_zero : compute_fibonacci_matrix_3 0 = 3 := by
  simp [compute_fibonacci_matrix_3]

/-- Constant-step recurrence `compute_fibonacci_matrix_3 (x + 1) = compute_fibonacci_matrix_3 x + 3`. -/
theorem compute_fibonacci_matrix_3_succ (x : Nat) : compute_fibonacci_matrix_3 (x + 1) = compute_fibonacci_matrix_3 x + 3 := by
  dsimp [compute_fibonacci_matrix_3]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_3_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_3 x < compute_fibonacci_matrix_3 y := by
  dsimp [compute_fibonacci_matrix_3]
  omega

/-- Injectivity of `compute_fibonacci_matrix_3` on `Nat`. -/
theorem compute_fibonacci_matrix_3_injective {x y : Nat} (h : compute_fibonacci_matrix_3 x = compute_fibonacci_matrix_3 y) : x = y := by
  dsimp [compute_fibonacci_matrix_3] at h
  omega

/-- Factorization `compute_fibonacci_matrix_3 x = 3 * (x + 1)`. -/
theorem compute_fibonacci_matrix_3_factor (x : Nat) : compute_fibonacci_matrix_3 x = 3 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_3]
  omega

/-- Divisibility: `3` divides every value of `compute_fibonacci_matrix_3`. -/
theorem compute_fibonacci_matrix_3_dvd (x : Nat) : 3 ∣ compute_fibonacci_matrix_3 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_3]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_3_sum (x y : Nat) : compute_fibonacci_matrix_3 x + compute_fibonacci_matrix_3 y = (x + y) * 3 + 6 := by
  dsimp [compute_fibonacci_matrix_3]
  omega

#guard compute_fibonacci_matrix_3 0 == 3
#guard compute_fibonacci_matrix_3 1 == 6
#guard compute_fibonacci_matrix_3 2 == 9
#eval compute_fibonacci_matrix_3 2
