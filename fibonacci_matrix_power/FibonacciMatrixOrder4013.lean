/-! # Fibonacci matrix power step (order 4013)
Formal Lean 4 verification for `compute_fibonacci_matrix_4013` in linear recurrences.
-/

/-- Linear recurrence model `x * 4013 + 4013` for Fibonacci matrix power step order 4013. -/
def compute_fibonacci_matrix_4013 (x : Nat) : Nat :=
  x * 4013 + 4013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_4013_pos (x : Nat) : compute_fibonacci_matrix_4013 x > 0 := by
  dsimp [compute_fibonacci_matrix_4013]
  omega

/-- Base value at zero equals `4013`. -/
theorem compute_fibonacci_matrix_4013_zero : compute_fibonacci_matrix_4013 0 = 4013 := by
  simp [compute_fibonacci_matrix_4013]

/-- Constant-step recurrence `compute_fibonacci_matrix_4013 (x + 1) = compute_fibonacci_matrix_4013 x + 4013`. -/
theorem compute_fibonacci_matrix_4013_succ (x : Nat) : compute_fibonacci_matrix_4013 (x + 1) = compute_fibonacci_matrix_4013 x + 4013 := by
  dsimp [compute_fibonacci_matrix_4013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_4013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_4013 x < compute_fibonacci_matrix_4013 y := by
  dsimp [compute_fibonacci_matrix_4013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_4013` on `Nat`. -/
theorem compute_fibonacci_matrix_4013_injective {x y : Nat} (h : compute_fibonacci_matrix_4013 x = compute_fibonacci_matrix_4013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_4013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_4013 x = 4013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_4013_factor (x : Nat) : compute_fibonacci_matrix_4013 x = 4013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_4013]
  omega

/-- Divisibility: `4013` divides every value of `compute_fibonacci_matrix_4013`. -/
theorem compute_fibonacci_matrix_4013_dvd (x : Nat) : 4013 ∣ compute_fibonacci_matrix_4013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_4013]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_4013_sum (x y : Nat) : compute_fibonacci_matrix_4013 x + compute_fibonacci_matrix_4013 y = (x + y) * 4013 + 8026 := by
  dsimp [compute_fibonacci_matrix_4013]
  omega

#guard compute_fibonacci_matrix_4013 0 == 4013
#guard compute_fibonacci_matrix_4013 1 == 8026
#guard compute_fibonacci_matrix_4013 2 == 12039
#eval compute_fibonacci_matrix_4013 2
