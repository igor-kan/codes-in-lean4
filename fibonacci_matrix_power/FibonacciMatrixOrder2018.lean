/-! # Fibonacci matrix power step (order 2018)
Formal Lean 4 verification for `compute_fibonacci_matrix_2018` in linear recurrences.
-/

/-- Linear recurrence model `x * 2018 + 2018` for Fibonacci matrix power step order 2018. -/
def compute_fibonacci_matrix_2018 (x : Nat) : Nat :=
  x * 2018 + 2018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_2018_pos (x : Nat) : compute_fibonacci_matrix_2018 x > 0 := by
  dsimp [compute_fibonacci_matrix_2018]
  omega

/-- Base value at zero equals `2018`. -/
theorem compute_fibonacci_matrix_2018_zero : compute_fibonacci_matrix_2018 0 = 2018 := by
  simp [compute_fibonacci_matrix_2018]

/-- Constant-step recurrence `compute_fibonacci_matrix_2018 (x + 1) = compute_fibonacci_matrix_2018 x + 2018`. -/
theorem compute_fibonacci_matrix_2018_succ (x : Nat) : compute_fibonacci_matrix_2018 (x + 1) = compute_fibonacci_matrix_2018 x + 2018 := by
  dsimp [compute_fibonacci_matrix_2018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_2018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_2018 x < compute_fibonacci_matrix_2018 y := by
  dsimp [compute_fibonacci_matrix_2018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_2018` on `Nat`. -/
theorem compute_fibonacci_matrix_2018_injective {x y : Nat} (h : compute_fibonacci_matrix_2018 x = compute_fibonacci_matrix_2018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_2018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_2018 x = 2018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_2018_factor (x : Nat) : compute_fibonacci_matrix_2018 x = 2018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_2018]
  omega

/-- Divisibility: `2018` divides every value of `compute_fibonacci_matrix_2018`. -/
theorem compute_fibonacci_matrix_2018_dvd (x : Nat) : 2018 ∣ compute_fibonacci_matrix_2018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_2018]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_2018_sum (x y : Nat) : compute_fibonacci_matrix_2018 x + compute_fibonacci_matrix_2018 y = (x + y) * 2018 + 4036 := by
  dsimp [compute_fibonacci_matrix_2018]
  omega

#guard compute_fibonacci_matrix_2018 0 == 2018
#guard compute_fibonacci_matrix_2018 1 == 4036
#guard compute_fibonacci_matrix_2018 2 == 6054
#eval compute_fibonacci_matrix_2018 2
