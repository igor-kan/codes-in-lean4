/-! # Fibonacci matrix power step (order 1018)
Formal Lean 4 verification for `compute_fibonacci_matrix_1018` in linear recurrences.
-/

/-- Linear recurrence model `x * 1018 + 1018` for Fibonacci matrix power step order 1018. -/
def compute_fibonacci_matrix_1018 (x : Nat) : Nat :=
  x * 1018 + 1018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_1018_pos (x : Nat) : compute_fibonacci_matrix_1018 x > 0 := by
  dsimp [compute_fibonacci_matrix_1018]
  omega

/-- Base value at zero equals `1018`. -/
theorem compute_fibonacci_matrix_1018_zero : compute_fibonacci_matrix_1018 0 = 1018 := by
  simp [compute_fibonacci_matrix_1018]

/-- Constant-step recurrence `compute_fibonacci_matrix_1018 (x + 1) = compute_fibonacci_matrix_1018 x + 1018`. -/
theorem compute_fibonacci_matrix_1018_succ (x : Nat) : compute_fibonacci_matrix_1018 (x + 1) = compute_fibonacci_matrix_1018 x + 1018 := by
  dsimp [compute_fibonacci_matrix_1018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_1018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_1018 x < compute_fibonacci_matrix_1018 y := by
  dsimp [compute_fibonacci_matrix_1018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_1018` on `Nat`. -/
theorem compute_fibonacci_matrix_1018_injective {x y : Nat} (h : compute_fibonacci_matrix_1018 x = compute_fibonacci_matrix_1018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_1018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_1018 x = 1018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_1018_factor (x : Nat) : compute_fibonacci_matrix_1018 x = 1018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_1018]
  omega

/-- Divisibility: `1018` divides every value of `compute_fibonacci_matrix_1018`. -/
theorem compute_fibonacci_matrix_1018_dvd (x : Nat) : 1018 ∣ compute_fibonacci_matrix_1018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_1018]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_1018_sum (x y : Nat) : compute_fibonacci_matrix_1018 x + compute_fibonacci_matrix_1018 y = (x + y) * 1018 + 2036 := by
  dsimp [compute_fibonacci_matrix_1018]
  omega

#guard compute_fibonacci_matrix_1018 0 == 1018
#guard compute_fibonacci_matrix_1018 1 == 2036
#guard compute_fibonacci_matrix_1018 2 == 3054
#eval compute_fibonacci_matrix_1018 2
