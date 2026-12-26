/-! # Fibonacci matrix power step (order 12013)
Formal Lean 4 verification for `compute_fibonacci_matrix_12013` in linear recurrences.
-/

/-- Linear recurrence model `x * 12013 + 12013` for Fibonacci matrix power step order 12013. -/
def compute_fibonacci_matrix_12013 (x : Nat) : Nat :=
  x * 12013 + 12013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_12013_pos (x : Nat) : compute_fibonacci_matrix_12013 x > 0 := by
  dsimp [compute_fibonacci_matrix_12013]
  omega

/-- Base value at zero equals `12013`. -/
theorem compute_fibonacci_matrix_12013_zero : compute_fibonacci_matrix_12013 0 = 12013 := by
  simp [compute_fibonacci_matrix_12013]

/-- Constant-step recurrence `compute_fibonacci_matrix_12013 (x + 1) = compute_fibonacci_matrix_12013 x + 12013`. -/
theorem compute_fibonacci_matrix_12013_succ (x : Nat) : compute_fibonacci_matrix_12013 (x + 1) = compute_fibonacci_matrix_12013 x + 12013 := by
  dsimp [compute_fibonacci_matrix_12013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_12013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_12013 x < compute_fibonacci_matrix_12013 y := by
  dsimp [compute_fibonacci_matrix_12013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_12013` on `Nat`. -/
theorem compute_fibonacci_matrix_12013_injective {x y : Nat} (h : compute_fibonacci_matrix_12013 x = compute_fibonacci_matrix_12013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_12013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_12013 x = 12013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_12013_factor (x : Nat) : compute_fibonacci_matrix_12013 x = 12013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_12013]
  omega

/-- Divisibility: `12013` divides every value of `compute_fibonacci_matrix_12013`. -/
theorem compute_fibonacci_matrix_12013_dvd (x : Nat) : 12013 ∣ compute_fibonacci_matrix_12013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_12013]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_12013_sum (x y : Nat) : compute_fibonacci_matrix_12013 x + compute_fibonacci_matrix_12013 y = (x + y) * 12013 + 24026 := by
  dsimp [compute_fibonacci_matrix_12013]
  omega

#guard compute_fibonacci_matrix_12013 0 == 12013
#guard compute_fibonacci_matrix_12013 1 == 24026
#guard compute_fibonacci_matrix_12013 2 == 36039
#eval compute_fibonacci_matrix_12013 2
