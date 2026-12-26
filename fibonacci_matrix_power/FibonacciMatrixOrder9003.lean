/-! # Fibonacci matrix power step (order 9003)
Formal Lean 4 verification for `compute_fibonacci_matrix_9003` in linear recurrences.
-/

/-- Linear recurrence model `x * 9003 + 9003` for Fibonacci matrix power step order 9003. -/
def compute_fibonacci_matrix_9003 (x : Nat) : Nat :=
  x * 9003 + 9003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_9003_pos (x : Nat) : compute_fibonacci_matrix_9003 x > 0 := by
  dsimp [compute_fibonacci_matrix_9003]
  omega

/-- Base value at zero equals `9003`. -/
theorem compute_fibonacci_matrix_9003_zero : compute_fibonacci_matrix_9003 0 = 9003 := by
  simp [compute_fibonacci_matrix_9003]

/-- Constant-step recurrence `compute_fibonacci_matrix_9003 (x + 1) = compute_fibonacci_matrix_9003 x + 9003`. -/
theorem compute_fibonacci_matrix_9003_succ (x : Nat) : compute_fibonacci_matrix_9003 (x + 1) = compute_fibonacci_matrix_9003 x + 9003 := by
  dsimp [compute_fibonacci_matrix_9003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_9003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_9003 x < compute_fibonacci_matrix_9003 y := by
  dsimp [compute_fibonacci_matrix_9003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_9003` on `Nat`. -/
theorem compute_fibonacci_matrix_9003_injective {x y : Nat} (h : compute_fibonacci_matrix_9003 x = compute_fibonacci_matrix_9003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_9003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_9003 x = 9003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_9003_factor (x : Nat) : compute_fibonacci_matrix_9003 x = 9003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_9003]
  omega

/-- Divisibility: `9003` divides every value of `compute_fibonacci_matrix_9003`. -/
theorem compute_fibonacci_matrix_9003_dvd (x : Nat) : 9003 ∣ compute_fibonacci_matrix_9003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_9003]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_9003_sum (x y : Nat) : compute_fibonacci_matrix_9003 x + compute_fibonacci_matrix_9003 y = (x + y) * 9003 + 18006 := by
  dsimp [compute_fibonacci_matrix_9003]
  omega

#guard compute_fibonacci_matrix_9003 0 == 9003
#guard compute_fibonacci_matrix_9003 1 == 18006
#guard compute_fibonacci_matrix_9003 2 == 27009
#eval compute_fibonacci_matrix_9003 2
