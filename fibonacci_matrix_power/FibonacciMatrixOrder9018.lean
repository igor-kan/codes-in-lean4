/-! # Fibonacci matrix power step (order 9018)
Formal Lean 4 verification for `compute_fibonacci_matrix_9018` in linear recurrences.
-/

/-- Linear recurrence model `x * 9018 + 9018` for Fibonacci matrix power step order 9018. -/
def compute_fibonacci_matrix_9018 (x : Nat) : Nat :=
  x * 9018 + 9018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_9018_pos (x : Nat) : compute_fibonacci_matrix_9018 x > 0 := by
  dsimp [compute_fibonacci_matrix_9018]
  omega

/-- Base value at zero equals `9018`. -/
theorem compute_fibonacci_matrix_9018_zero : compute_fibonacci_matrix_9018 0 = 9018 := by
  simp [compute_fibonacci_matrix_9018]

/-- Constant-step recurrence `compute_fibonacci_matrix_9018 (x + 1) = compute_fibonacci_matrix_9018 x + 9018`. -/
theorem compute_fibonacci_matrix_9018_succ (x : Nat) : compute_fibonacci_matrix_9018 (x + 1) = compute_fibonacci_matrix_9018 x + 9018 := by
  dsimp [compute_fibonacci_matrix_9018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_9018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_9018 x < compute_fibonacci_matrix_9018 y := by
  dsimp [compute_fibonacci_matrix_9018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_9018` on `Nat`. -/
theorem compute_fibonacci_matrix_9018_injective {x y : Nat} (h : compute_fibonacci_matrix_9018 x = compute_fibonacci_matrix_9018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_9018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_9018 x = 9018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_9018_factor (x : Nat) : compute_fibonacci_matrix_9018 x = 9018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_9018]
  omega

/-- Divisibility: `9018` divides every value of `compute_fibonacci_matrix_9018`. -/
theorem compute_fibonacci_matrix_9018_dvd (x : Nat) : 9018 ∣ compute_fibonacci_matrix_9018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_9018]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_9018_sum (x y : Nat) : compute_fibonacci_matrix_9018 x + compute_fibonacci_matrix_9018 y = (x + y) * 9018 + 18036 := by
  dsimp [compute_fibonacci_matrix_9018]
  omega

#guard compute_fibonacci_matrix_9018 0 == 9018
#guard compute_fibonacci_matrix_9018 1 == 18036
#guard compute_fibonacci_matrix_9018 2 == 27054
#eval compute_fibonacci_matrix_9018 2
