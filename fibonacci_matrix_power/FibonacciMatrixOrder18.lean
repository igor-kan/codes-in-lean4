/-! # Fibonacci matrix power step (order 18)
Formal Lean 4 verification for `compute_fibonacci_matrix_18` in linear recurrences.
-/

/-- Linear recurrence model `x * 18 + 18` for Fibonacci matrix power step order 18. -/
def compute_fibonacci_matrix_18 (x : Nat) : Nat :=
  x * 18 + 18

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_18_pos (x : Nat) : compute_fibonacci_matrix_18 x > 0 := by
  dsimp [compute_fibonacci_matrix_18]
  omega

/-- Base value at zero equals `18`. -/
theorem compute_fibonacci_matrix_18_zero : compute_fibonacci_matrix_18 0 = 18 := by
  simp [compute_fibonacci_matrix_18]

/-- Constant-step recurrence `compute_fibonacci_matrix_18 (x + 1) = compute_fibonacci_matrix_18 x + 18`. -/
theorem compute_fibonacci_matrix_18_succ (x : Nat) : compute_fibonacci_matrix_18 (x + 1) = compute_fibonacci_matrix_18 x + 18 := by
  dsimp [compute_fibonacci_matrix_18]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_18_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_18 x < compute_fibonacci_matrix_18 y := by
  dsimp [compute_fibonacci_matrix_18]
  omega

/-- Injectivity of `compute_fibonacci_matrix_18` on `Nat`. -/
theorem compute_fibonacci_matrix_18_injective {x y : Nat} (h : compute_fibonacci_matrix_18 x = compute_fibonacci_matrix_18 y) : x = y := by
  dsimp [compute_fibonacci_matrix_18] at h
  omega

/-- Factorization `compute_fibonacci_matrix_18 x = 18 * (x + 1)`. -/
theorem compute_fibonacci_matrix_18_factor (x : Nat) : compute_fibonacci_matrix_18 x = 18 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_18]
  omega

/-- Divisibility: `18` divides every value of `compute_fibonacci_matrix_18`. -/
theorem compute_fibonacci_matrix_18_dvd (x : Nat) : 18 ∣ compute_fibonacci_matrix_18 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_18]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_18_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_18 x ≤ compute_fibonacci_matrix_18 y := by
  dsimp [compute_fibonacci_matrix_18]
  omega

#guard compute_fibonacci_matrix_18 0 == 18
#guard compute_fibonacci_matrix_18 1 == 36
#guard compute_fibonacci_matrix_18 2 == 54
#eval compute_fibonacci_matrix_18 2
