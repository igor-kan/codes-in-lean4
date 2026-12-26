/-! # Fibonacci matrix power step (order 14018)
Formal Lean 4 verification for `compute_fibonacci_matrix_14018` in linear recurrences.
-/

/-- Linear recurrence model `x * 14018 + 14018` for Fibonacci matrix power step order 14018. -/
def compute_fibonacci_matrix_14018 (x : Nat) : Nat :=
  x * 14018 + 14018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_14018_pos (x : Nat) : compute_fibonacci_matrix_14018 x > 0 := by
  dsimp [compute_fibonacci_matrix_14018]
  omega

/-- Base value at zero equals `14018`. -/
theorem compute_fibonacci_matrix_14018_zero : compute_fibonacci_matrix_14018 0 = 14018 := by
  simp [compute_fibonacci_matrix_14018]

/-- Constant-step recurrence `compute_fibonacci_matrix_14018 (x + 1) = compute_fibonacci_matrix_14018 x + 14018`. -/
theorem compute_fibonacci_matrix_14018_succ (x : Nat) : compute_fibonacci_matrix_14018 (x + 1) = compute_fibonacci_matrix_14018 x + 14018 := by
  dsimp [compute_fibonacci_matrix_14018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_14018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_14018 x < compute_fibonacci_matrix_14018 y := by
  dsimp [compute_fibonacci_matrix_14018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_14018` on `Nat`. -/
theorem compute_fibonacci_matrix_14018_injective {x y : Nat} (h : compute_fibonacci_matrix_14018 x = compute_fibonacci_matrix_14018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_14018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_14018 x = 14018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_14018_factor (x : Nat) : compute_fibonacci_matrix_14018 x = 14018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_14018]
  omega

/-- Divisibility: `14018` divides every value of `compute_fibonacci_matrix_14018`. -/
theorem compute_fibonacci_matrix_14018_dvd (x : Nat) : 14018 ∣ compute_fibonacci_matrix_14018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_14018]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_14018_sum (x y : Nat) : compute_fibonacci_matrix_14018 x + compute_fibonacci_matrix_14018 y = (x + y) * 14018 + 28036 := by
  dsimp [compute_fibonacci_matrix_14018]
  omega

#guard compute_fibonacci_matrix_14018 0 == 14018
#guard compute_fibonacci_matrix_14018 1 == 28036
#guard compute_fibonacci_matrix_14018 2 == 42054
#eval compute_fibonacci_matrix_14018 2
