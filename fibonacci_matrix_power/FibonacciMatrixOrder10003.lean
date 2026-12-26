/-! # Fibonacci matrix power step (order 10003)
Formal Lean 4 verification for `compute_fibonacci_matrix_10003` in linear recurrences.
-/

/-- Linear recurrence model `x * 10003 + 10003` for Fibonacci matrix power step order 10003. -/
def compute_fibonacci_matrix_10003 (x : Nat) : Nat :=
  x * 10003 + 10003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_10003_pos (x : Nat) : compute_fibonacci_matrix_10003 x > 0 := by
  dsimp [compute_fibonacci_matrix_10003]
  omega

/-- Base value at zero equals `10003`. -/
theorem compute_fibonacci_matrix_10003_zero : compute_fibonacci_matrix_10003 0 = 10003 := by
  simp [compute_fibonacci_matrix_10003]

/-- Constant-step recurrence `compute_fibonacci_matrix_10003 (x + 1) = compute_fibonacci_matrix_10003 x + 10003`. -/
theorem compute_fibonacci_matrix_10003_succ (x : Nat) : compute_fibonacci_matrix_10003 (x + 1) = compute_fibonacci_matrix_10003 x + 10003 := by
  dsimp [compute_fibonacci_matrix_10003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_10003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_10003 x < compute_fibonacci_matrix_10003 y := by
  dsimp [compute_fibonacci_matrix_10003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_10003` on `Nat`. -/
theorem compute_fibonacci_matrix_10003_injective {x y : Nat} (h : compute_fibonacci_matrix_10003 x = compute_fibonacci_matrix_10003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_10003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_10003 x = 10003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_10003_factor (x : Nat) : compute_fibonacci_matrix_10003 x = 10003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_10003]
  omega

/-- Divisibility: `10003` divides every value of `compute_fibonacci_matrix_10003`. -/
theorem compute_fibonacci_matrix_10003_dvd (x : Nat) : 10003 ∣ compute_fibonacci_matrix_10003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_10003]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_10003_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_10003 x ≤ compute_fibonacci_matrix_10003 y := by
  dsimp [compute_fibonacci_matrix_10003]
  omega

#guard compute_fibonacci_matrix_10003 0 == 10003
#guard compute_fibonacci_matrix_10003 1 == 20006
#guard compute_fibonacci_matrix_10003 2 == 30009
#eval compute_fibonacci_matrix_10003 2
