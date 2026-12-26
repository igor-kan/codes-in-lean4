/-! # Fibonacci matrix power step (order 2003)
Formal Lean 4 verification for `compute_fibonacci_matrix_2003` in linear recurrences.
-/

/-- Linear recurrence model `x * 2003 + 2003` for Fibonacci matrix power step order 2003. -/
def compute_fibonacci_matrix_2003 (x : Nat) : Nat :=
  x * 2003 + 2003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_2003_pos (x : Nat) : compute_fibonacci_matrix_2003 x > 0 := by
  dsimp [compute_fibonacci_matrix_2003]
  omega

/-- Base value at zero equals `2003`. -/
theorem compute_fibonacci_matrix_2003_zero : compute_fibonacci_matrix_2003 0 = 2003 := by
  simp [compute_fibonacci_matrix_2003]

/-- Constant-step recurrence `compute_fibonacci_matrix_2003 (x + 1) = compute_fibonacci_matrix_2003 x + 2003`. -/
theorem compute_fibonacci_matrix_2003_succ (x : Nat) : compute_fibonacci_matrix_2003 (x + 1) = compute_fibonacci_matrix_2003 x + 2003 := by
  dsimp [compute_fibonacci_matrix_2003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_2003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_2003 x < compute_fibonacci_matrix_2003 y := by
  dsimp [compute_fibonacci_matrix_2003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_2003` on `Nat`. -/
theorem compute_fibonacci_matrix_2003_injective {x y : Nat} (h : compute_fibonacci_matrix_2003 x = compute_fibonacci_matrix_2003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_2003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_2003 x = 2003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_2003_factor (x : Nat) : compute_fibonacci_matrix_2003 x = 2003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_2003]
  omega

/-- Divisibility: `2003` divides every value of `compute_fibonacci_matrix_2003`. -/
theorem compute_fibonacci_matrix_2003_dvd (x : Nat) : 2003 ∣ compute_fibonacci_matrix_2003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_2003]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_2003_sum (x y : Nat) : compute_fibonacci_matrix_2003 x + compute_fibonacci_matrix_2003 y = (x + y) * 2003 + 4006 := by
  dsimp [compute_fibonacci_matrix_2003]
  omega

#guard compute_fibonacci_matrix_2003 0 == 2003
#guard compute_fibonacci_matrix_2003 1 == 4006
#guard compute_fibonacci_matrix_2003 2 == 6009
#eval compute_fibonacci_matrix_2003 2
