/-! # Fibonacci matrix power step (order 1013)
Formal Lean 4 verification for `compute_fibonacci_matrix_1013` in linear recurrences.
-/

/-- Linear recurrence model `x * 1013 + 1013` for Fibonacci matrix power step order 1013. -/
def compute_fibonacci_matrix_1013 (x : Nat) : Nat :=
  x * 1013 + 1013

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_1013_pos (x : Nat) : compute_fibonacci_matrix_1013 x > 0 := by
  dsimp [compute_fibonacci_matrix_1013]
  omega

/-- Base value at zero equals `1013`. -/
theorem compute_fibonacci_matrix_1013_zero : compute_fibonacci_matrix_1013 0 = 1013 := by
  simp [compute_fibonacci_matrix_1013]

/-- Constant-step recurrence `compute_fibonacci_matrix_1013 (x + 1) = compute_fibonacci_matrix_1013 x + 1013`. -/
theorem compute_fibonacci_matrix_1013_succ (x : Nat) : compute_fibonacci_matrix_1013 (x + 1) = compute_fibonacci_matrix_1013 x + 1013 := by
  dsimp [compute_fibonacci_matrix_1013]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_1013_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_1013 x < compute_fibonacci_matrix_1013 y := by
  dsimp [compute_fibonacci_matrix_1013]
  omega

/-- Injectivity of `compute_fibonacci_matrix_1013` on `Nat`. -/
theorem compute_fibonacci_matrix_1013_injective {x y : Nat} (h : compute_fibonacci_matrix_1013 x = compute_fibonacci_matrix_1013 y) : x = y := by
  dsimp [compute_fibonacci_matrix_1013] at h
  omega

/-- Factorization `compute_fibonacci_matrix_1013 x = 1013 * (x + 1)`. -/
theorem compute_fibonacci_matrix_1013_factor (x : Nat) : compute_fibonacci_matrix_1013 x = 1013 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_1013]
  omega

/-- Divisibility: `1013` divides every value of `compute_fibonacci_matrix_1013`. -/
theorem compute_fibonacci_matrix_1013_dvd (x : Nat) : 1013 ∣ compute_fibonacci_matrix_1013 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_1013]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_1013_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_1013 x ≤ compute_fibonacci_matrix_1013 y := by
  dsimp [compute_fibonacci_matrix_1013]
  omega

#guard compute_fibonacci_matrix_1013 0 == 1013
#guard compute_fibonacci_matrix_1013 1 == 2026
#guard compute_fibonacci_matrix_1013 2 == 3039
#eval compute_fibonacci_matrix_1013 2
