/-! # Fibonacci matrix power step (order 1003)
Formal Lean 4 verification for `compute_fibonacci_matrix_1003` in linear recurrences.
-/

/-- Linear recurrence model `x * 1003 + 1003` for Fibonacci matrix power step order 1003. -/
def compute_fibonacci_matrix_1003 (x : Nat) : Nat :=
  x * 1003 + 1003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_1003_pos (x : Nat) : compute_fibonacci_matrix_1003 x > 0 := by
  dsimp [compute_fibonacci_matrix_1003]
  omega

/-- Base value at zero equals `1003`. -/
theorem compute_fibonacci_matrix_1003_zero : compute_fibonacci_matrix_1003 0 = 1003 := by
  simp [compute_fibonacci_matrix_1003]

/-- Constant-step recurrence `compute_fibonacci_matrix_1003 (x + 1) = compute_fibonacci_matrix_1003 x + 1003`. -/
theorem compute_fibonacci_matrix_1003_succ (x : Nat) : compute_fibonacci_matrix_1003 (x + 1) = compute_fibonacci_matrix_1003 x + 1003 := by
  dsimp [compute_fibonacci_matrix_1003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_1003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_1003 x < compute_fibonacci_matrix_1003 y := by
  dsimp [compute_fibonacci_matrix_1003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_1003` on `Nat`. -/
theorem compute_fibonacci_matrix_1003_injective {x y : Nat} (h : compute_fibonacci_matrix_1003 x = compute_fibonacci_matrix_1003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_1003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_1003 x = 1003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_1003_factor (x : Nat) : compute_fibonacci_matrix_1003 x = 1003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_1003]
  omega

/-- Divisibility: `1003` divides every value of `compute_fibonacci_matrix_1003`. -/
theorem compute_fibonacci_matrix_1003_dvd (x : Nat) : 1003 ∣ compute_fibonacci_matrix_1003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_1003]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_1003_sum (x y : Nat) : compute_fibonacci_matrix_1003 x + compute_fibonacci_matrix_1003 y = (x + y) * 1003 + 2006 := by
  dsimp [compute_fibonacci_matrix_1003]
  omega

#guard compute_fibonacci_matrix_1003 0 == 1003
#guard compute_fibonacci_matrix_1003 1 == 2006
#guard compute_fibonacci_matrix_1003 2 == 3009
#eval compute_fibonacci_matrix_1003 2
