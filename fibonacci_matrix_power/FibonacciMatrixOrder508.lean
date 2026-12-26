/-! # Fibonacci matrix power step (order 508)
Formal Lean 4 verification for `compute_fibonacci_matrix_508` in linear recurrences.
-/

/-- Linear recurrence model `x * 508 + 508` for Fibonacci matrix power step order 508. -/
def compute_fibonacci_matrix_508 (x : Nat) : Nat :=
  x * 508 + 508

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_508_pos (x : Nat) : compute_fibonacci_matrix_508 x > 0 := by
  dsimp [compute_fibonacci_matrix_508]
  omega

/-- Base value at zero equals `508`. -/
theorem compute_fibonacci_matrix_508_zero : compute_fibonacci_matrix_508 0 = 508 := by
  simp [compute_fibonacci_matrix_508]

/-- Constant-step recurrence `compute_fibonacci_matrix_508 (x + 1) = compute_fibonacci_matrix_508 x + 508`. -/
theorem compute_fibonacci_matrix_508_succ (x : Nat) : compute_fibonacci_matrix_508 (x + 1) = compute_fibonacci_matrix_508 x + 508 := by
  dsimp [compute_fibonacci_matrix_508]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_508_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_508 x < compute_fibonacci_matrix_508 y := by
  dsimp [compute_fibonacci_matrix_508]
  omega

/-- Injectivity of `compute_fibonacci_matrix_508` on `Nat`. -/
theorem compute_fibonacci_matrix_508_injective {x y : Nat} (h : compute_fibonacci_matrix_508 x = compute_fibonacci_matrix_508 y) : x = y := by
  dsimp [compute_fibonacci_matrix_508] at h
  omega

/-- Factorization `compute_fibonacci_matrix_508 x = 508 * (x + 1)`. -/
theorem compute_fibonacci_matrix_508_factor (x : Nat) : compute_fibonacci_matrix_508 x = 508 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_508]
  omega

/-- Divisibility: `508` divides every value of `compute_fibonacci_matrix_508`. -/
theorem compute_fibonacci_matrix_508_dvd (x : Nat) : 508 ∣ compute_fibonacci_matrix_508 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_508]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_508_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_508 x ≤ compute_fibonacci_matrix_508 y := by
  dsimp [compute_fibonacci_matrix_508]
  omega

#guard compute_fibonacci_matrix_508 0 == 508
#guard compute_fibonacci_matrix_508 1 == 1016
#guard compute_fibonacci_matrix_508 2 == 1524
#eval compute_fibonacci_matrix_508 2
