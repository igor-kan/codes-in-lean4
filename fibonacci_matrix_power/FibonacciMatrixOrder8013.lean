/-! # Fibonacci matrix power step (order 8013)
Formal Lean 4 verification for `compute_fibonacci_matrix_8013` in linear recurrences.
-/

/-- Linear recurrence model `x * 8013 + 8013` for Fibonacci matrix power step order 8013. -/
def compute_fibonacci_matrix_8013 (x : Nat) : Nat :=
  x * 8013 + 8013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_8013_pos (x : Nat) : compute_fibonacci_matrix_8013 x > 0 := by
  dsimp [compute_fibonacci_matrix_8013]
  omega

/-- Base value at zero equals `8013`. -/
theorem compute_fibonacci_matrix_8013_zero : compute_fibonacci_matrix_8013 0 = 8013 := by
  simp [compute_fibonacci_matrix_8013]

/-- Constant-step recurrence `compute_fibonacci_matrix_8013 (x + 1) = compute_fibonacci_matrix_8013 x + 8013`. -/
theorem compute_fibonacci_matrix_8013_succ (x : Nat) : compute_fibonacci_matrix_8013 (x + 1) = compute_fibonacci_matrix_8013 x + 8013 := by
  dsimp [compute_fibonacci_matrix_8013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_8013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_8013 x < compute_fibonacci_matrix_8013 y := by
  dsimp [compute_fibonacci_matrix_8013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_8013` on `Nat`. -/
theorem compute_fibonacci_matrix_8013_injective {x y : Nat} (h : compute_fibonacci_matrix_8013 x = compute_fibonacci_matrix_8013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_8013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_8013 x = 8013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_8013_factor (x : Nat) : compute_fibonacci_matrix_8013 x = 8013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_8013]
  omega

/-- Divisibility: `8013` divides every value of `compute_fibonacci_matrix_8013`. -/
theorem compute_fibonacci_matrix_8013_dvd (x : Nat) : 8013 ∣ compute_fibonacci_matrix_8013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_8013]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_8013_sum (x y : Nat) : compute_fibonacci_matrix_8013 x + compute_fibonacci_matrix_8013 y = (x + y) * 8013 + 16026 := by
  dsimp [compute_fibonacci_matrix_8013]
  omega

#guard compute_fibonacci_matrix_8013 0 == 8013
#guard compute_fibonacci_matrix_8013 1 == 16026
#guard compute_fibonacci_matrix_8013 2 == 24039
#eval compute_fibonacci_matrix_8013 2
