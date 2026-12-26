/-! # Fibonacci matrix power step (order 8008)
Formal Lean 4 verification for `compute_fibonacci_matrix_8008` in linear recurrences.
-/

/-- Linear recurrence model `x * 8008 + 8008` for Fibonacci matrix power step order 8008. -/
def compute_fibonacci_matrix_8008 (x : Nat) : Nat :=
  x * 8008 + 8008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_8008_pos (x : Nat) : compute_fibonacci_matrix_8008 x > 0 := by
  dsimp [compute_fibonacci_matrix_8008]
  omega

/-- Base value at zero equals `8008`. -/
theorem compute_fibonacci_matrix_8008_zero : compute_fibonacci_matrix_8008 0 = 8008 := by
  simp [compute_fibonacci_matrix_8008]

/-- Constant-step recurrence `compute_fibonacci_matrix_8008 (x + 1) = compute_fibonacci_matrix_8008 x + 8008`. -/
theorem compute_fibonacci_matrix_8008_succ (x : Nat) : compute_fibonacci_matrix_8008 (x + 1) = compute_fibonacci_matrix_8008 x + 8008 := by
  dsimp [compute_fibonacci_matrix_8008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_8008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_8008 x < compute_fibonacci_matrix_8008 y := by
  dsimp [compute_fibonacci_matrix_8008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_8008` on `Nat`. -/
theorem compute_fibonacci_matrix_8008_injective {x y : Nat} (h : compute_fibonacci_matrix_8008 x = compute_fibonacci_matrix_8008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_8008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_8008 x = 8008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_8008_factor (x : Nat) : compute_fibonacci_matrix_8008 x = 8008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_8008]
  omega

/-- Divisibility: `8008` divides every value of `compute_fibonacci_matrix_8008`. -/
theorem compute_fibonacci_matrix_8008_dvd (x : Nat) : 8008 ∣ compute_fibonacci_matrix_8008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_8008]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_8008_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_8008 x ≤ compute_fibonacci_matrix_8008 y := by
  dsimp [compute_fibonacci_matrix_8008]
  omega

#guard compute_fibonacci_matrix_8008 0 == 8008
#guard compute_fibonacci_matrix_8008 1 == 16016
#guard compute_fibonacci_matrix_8008 2 == 24024
#eval compute_fibonacci_matrix_8008 2
