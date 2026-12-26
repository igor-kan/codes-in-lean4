/-! # Fibonacci matrix power step (order 33)
Formal Lean 4 verification for `compute_fibonacci_matrix_33` in linear recurrences.
-/

/-- Linear recurrence model `x * 33 + 33` for Fibonacci matrix power step order 33. -/
def compute_fibonacci_matrix_33 (x : Nat) : Nat :=
  x * 33 + 33

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_33_pos (x : Nat) : compute_fibonacci_matrix_33 x > 0 := by
  dsimp [compute_fibonacci_matrix_33]
  omega

/-- Base value at zero equals `33`. -/
theorem compute_fibonacci_matrix_33_zero : compute_fibonacci_matrix_33 0 = 33 := by
  simp [compute_fibonacci_matrix_33]

/-- Constant-step recurrence `compute_fibonacci_matrix_33 (x + 1) = compute_fibonacci_matrix_33 x + 33`. -/
theorem compute_fibonacci_matrix_33_succ (x : Nat) : compute_fibonacci_matrix_33 (x + 1) = compute_fibonacci_matrix_33 x + 33 := by
  dsimp [compute_fibonacci_matrix_33]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_33_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_33 x < compute_fibonacci_matrix_33 y := by
  dsimp [compute_fibonacci_matrix_33]
  omega

/-- Injectivity of `compute_fibonacci_matrix_33` on `Nat`. -/
theorem compute_fibonacci_matrix_33_injective {x y : Nat} (h : compute_fibonacci_matrix_33 x = compute_fibonacci_matrix_33 y) : x = y := by
  dsimp [compute_fibonacci_matrix_33] at h
  omega

/-- Factorization `compute_fibonacci_matrix_33 x = 33 * (x + 1)`. -/
theorem compute_fibonacci_matrix_33_factor (x : Nat) : compute_fibonacci_matrix_33 x = 33 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_33]
  omega

/-- Divisibility: `33` divides every value of `compute_fibonacci_matrix_33`. -/
theorem compute_fibonacci_matrix_33_dvd (x : Nat) : 33 ∣ compute_fibonacci_matrix_33 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_33]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_33_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_33 x ≤ compute_fibonacci_matrix_33 y := by
  dsimp [compute_fibonacci_matrix_33]
  omega

#guard compute_fibonacci_matrix_33 0 == 33
#guard compute_fibonacci_matrix_33 1 == 66
#guard compute_fibonacci_matrix_33 2 == 99
#eval compute_fibonacci_matrix_33 2
