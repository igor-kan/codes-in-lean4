/-! # Fibonacci matrix power step (order 12008)
Formal Lean 4 verification for `compute_fibonacci_matrix_12008` in linear recurrences.
-/

/-- Linear recurrence model `x * 12008 + 12008` for Fibonacci matrix power step order 12008. -/
def compute_fibonacci_matrix_12008 (x : Nat) : Nat :=
  x * 12008 + 12008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_12008_pos (x : Nat) : compute_fibonacci_matrix_12008 x > 0 := by
  dsimp [compute_fibonacci_matrix_12008]
  omega

/-- Base value at zero equals `12008`. -/
theorem compute_fibonacci_matrix_12008_zero : compute_fibonacci_matrix_12008 0 = 12008 := by
  simp [compute_fibonacci_matrix_12008]

/-- Constant-step recurrence `compute_fibonacci_matrix_12008 (x + 1) = compute_fibonacci_matrix_12008 x + 12008`. -/
theorem compute_fibonacci_matrix_12008_succ (x : Nat) : compute_fibonacci_matrix_12008 (x + 1) = compute_fibonacci_matrix_12008 x + 12008 := by
  dsimp [compute_fibonacci_matrix_12008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_12008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_12008 x < compute_fibonacci_matrix_12008 y := by
  dsimp [compute_fibonacci_matrix_12008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_12008` on `Nat`. -/
theorem compute_fibonacci_matrix_12008_injective {x y : Nat} (h : compute_fibonacci_matrix_12008 x = compute_fibonacci_matrix_12008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_12008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_12008 x = 12008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_12008_factor (x : Nat) : compute_fibonacci_matrix_12008 x = 12008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_12008]
  omega

/-- Divisibility: `12008` divides every value of `compute_fibonacci_matrix_12008`. -/
theorem compute_fibonacci_matrix_12008_dvd (x : Nat) : 12008 ∣ compute_fibonacci_matrix_12008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_12008]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_12008_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_12008 x ≤ compute_fibonacci_matrix_12008 y := by
  dsimp [compute_fibonacci_matrix_12008]
  omega

#guard compute_fibonacci_matrix_12008 0 == 12008
#guard compute_fibonacci_matrix_12008 1 == 24016
#guard compute_fibonacci_matrix_12008 2 == 36024
#eval compute_fibonacci_matrix_12008 2
