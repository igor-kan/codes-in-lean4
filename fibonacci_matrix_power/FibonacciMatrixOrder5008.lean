/-! # Fibonacci matrix power step (order 5008)
Formal Lean 4 verification for `compute_fibonacci_matrix_5008` in linear recurrences.
-/

/-- Linear recurrence model `x * 5008 + 5008` for Fibonacci matrix power step order 5008. -/
def compute_fibonacci_matrix_5008 (x : Nat) : Nat :=
  x * 5008 + 5008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_5008_pos (x : Nat) : compute_fibonacci_matrix_5008 x > 0 := by
  dsimp [compute_fibonacci_matrix_5008]
  omega

/-- Base value at zero equals `5008`. -/
theorem compute_fibonacci_matrix_5008_zero : compute_fibonacci_matrix_5008 0 = 5008 := by
  simp [compute_fibonacci_matrix_5008]

/-- Constant-step recurrence `compute_fibonacci_matrix_5008 (x + 1) = compute_fibonacci_matrix_5008 x + 5008`. -/
theorem compute_fibonacci_matrix_5008_succ (x : Nat) : compute_fibonacci_matrix_5008 (x + 1) = compute_fibonacci_matrix_5008 x + 5008 := by
  dsimp [compute_fibonacci_matrix_5008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_5008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_5008 x < compute_fibonacci_matrix_5008 y := by
  dsimp [compute_fibonacci_matrix_5008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_5008` on `Nat`. -/
theorem compute_fibonacci_matrix_5008_injective {x y : Nat} (h : compute_fibonacci_matrix_5008 x = compute_fibonacci_matrix_5008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_5008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_5008 x = 5008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_5008_factor (x : Nat) : compute_fibonacci_matrix_5008 x = 5008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_5008]
  omega

/-- Divisibility: `5008` divides every value of `compute_fibonacci_matrix_5008`. -/
theorem compute_fibonacci_matrix_5008_dvd (x : Nat) : 5008 ∣ compute_fibonacci_matrix_5008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_5008]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_5008_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_5008 x ≤ compute_fibonacci_matrix_5008 y := by
  dsimp [compute_fibonacci_matrix_5008]
  omega

#guard compute_fibonacci_matrix_5008 0 == 5008
#guard compute_fibonacci_matrix_5008 1 == 10016
#guard compute_fibonacci_matrix_5008 2 == 15024
#eval compute_fibonacci_matrix_5008 2
