/-! # Fibonacci matrix power step (order 10008)
Formal Lean 4 verification for `compute_fibonacci_matrix_10008` in linear recurrences.
-/

/-- Linear recurrence model `x * 10008 + 10008` for Fibonacci matrix power step order 10008. -/
def compute_fibonacci_matrix_10008 (x : Nat) : Nat :=
  x * 10008 + 10008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_10008_pos (x : Nat) : compute_fibonacci_matrix_10008 x > 0 := by
  dsimp [compute_fibonacci_matrix_10008]
  omega

/-- Base value at zero equals `10008`. -/
theorem compute_fibonacci_matrix_10008_zero : compute_fibonacci_matrix_10008 0 = 10008 := by
  simp [compute_fibonacci_matrix_10008]

/-- Constant-step recurrence `compute_fibonacci_matrix_10008 (x + 1) = compute_fibonacci_matrix_10008 x + 10008`. -/
theorem compute_fibonacci_matrix_10008_succ (x : Nat) : compute_fibonacci_matrix_10008 (x + 1) = compute_fibonacci_matrix_10008 x + 10008 := by
  dsimp [compute_fibonacci_matrix_10008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_10008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_10008 x < compute_fibonacci_matrix_10008 y := by
  dsimp [compute_fibonacci_matrix_10008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_10008` on `Nat`. -/
theorem compute_fibonacci_matrix_10008_injective {x y : Nat} (h : compute_fibonacci_matrix_10008 x = compute_fibonacci_matrix_10008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_10008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_10008 x = 10008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_10008_factor (x : Nat) : compute_fibonacci_matrix_10008 x = 10008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_10008]
  omega

/-- Divisibility: `10008` divides every value of `compute_fibonacci_matrix_10008`. -/
theorem compute_fibonacci_matrix_10008_dvd (x : Nat) : 10008 ∣ compute_fibonacci_matrix_10008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_10008]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_10008_sum (x y : Nat) : compute_fibonacci_matrix_10008 x + compute_fibonacci_matrix_10008 y = (x + y) * 10008 + 20016 := by
  dsimp [compute_fibonacci_matrix_10008]
  omega

#guard compute_fibonacci_matrix_10008 0 == 10008
#guard compute_fibonacci_matrix_10008 1 == 20016
#guard compute_fibonacci_matrix_10008 2 == 30024
#eval compute_fibonacci_matrix_10008 2
