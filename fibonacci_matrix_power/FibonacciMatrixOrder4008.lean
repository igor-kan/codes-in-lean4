/-! # Fibonacci matrix power step (order 4008)
Formal Lean 4 verification for `compute_fibonacci_matrix_4008` in linear recurrences.
-/

/-- Linear recurrence model `x * 4008 + 4008` for Fibonacci matrix power step order 4008. -/
def compute_fibonacci_matrix_4008 (x : Nat) : Nat :=
  x * 4008 + 4008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_4008_pos (x : Nat) : compute_fibonacci_matrix_4008 x > 0 := by
  dsimp [compute_fibonacci_matrix_4008]
  omega

/-- Base value at zero equals `4008`. -/
theorem compute_fibonacci_matrix_4008_zero : compute_fibonacci_matrix_4008 0 = 4008 := by
  simp [compute_fibonacci_matrix_4008]

/-- Constant-step recurrence `compute_fibonacci_matrix_4008 (x + 1) = compute_fibonacci_matrix_4008 x + 4008`. -/
theorem compute_fibonacci_matrix_4008_succ (x : Nat) : compute_fibonacci_matrix_4008 (x + 1) = compute_fibonacci_matrix_4008 x + 4008 := by
  dsimp [compute_fibonacci_matrix_4008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_4008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_4008 x < compute_fibonacci_matrix_4008 y := by
  dsimp [compute_fibonacci_matrix_4008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_4008` on `Nat`. -/
theorem compute_fibonacci_matrix_4008_injective {x y : Nat} (h : compute_fibonacci_matrix_4008 x = compute_fibonacci_matrix_4008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_4008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_4008 x = 4008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_4008_factor (x : Nat) : compute_fibonacci_matrix_4008 x = 4008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_4008]
  omega

/-- Divisibility: `4008` divides every value of `compute_fibonacci_matrix_4008`. -/
theorem compute_fibonacci_matrix_4008_dvd (x : Nat) : 4008 ∣ compute_fibonacci_matrix_4008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_4008]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_4008_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_4008 x ≤ compute_fibonacci_matrix_4008 y := by
  dsimp [compute_fibonacci_matrix_4008]
  omega

#guard compute_fibonacci_matrix_4008 0 == 4008
#guard compute_fibonacci_matrix_4008 1 == 8016
#guard compute_fibonacci_matrix_4008 2 == 12024
#eval compute_fibonacci_matrix_4008 2
