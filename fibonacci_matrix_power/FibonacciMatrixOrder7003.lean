/-! # Fibonacci matrix power step (order 7003)
Formal Lean 4 verification for `compute_fibonacci_matrix_7003` in linear recurrences.
-/

/-- Linear recurrence model `x * 7003 + 7003` for Fibonacci matrix power step order 7003. -/
def compute_fibonacci_matrix_7003 (x : Nat) : Nat :=
  x * 7003 + 7003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_7003_pos (x : Nat) : compute_fibonacci_matrix_7003 x > 0 := by
  dsimp [compute_fibonacci_matrix_7003]
  omega

/-- Base value at zero equals `7003`. -/
theorem compute_fibonacci_matrix_7003_zero : compute_fibonacci_matrix_7003 0 = 7003 := by
  simp [compute_fibonacci_matrix_7003]

/-- Constant-step recurrence `compute_fibonacci_matrix_7003 (x + 1) = compute_fibonacci_matrix_7003 x + 7003`. -/
theorem compute_fibonacci_matrix_7003_succ (x : Nat) : compute_fibonacci_matrix_7003 (x + 1) = compute_fibonacci_matrix_7003 x + 7003 := by
  dsimp [compute_fibonacci_matrix_7003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_7003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_7003 x < compute_fibonacci_matrix_7003 y := by
  dsimp [compute_fibonacci_matrix_7003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_7003` on `Nat`. -/
theorem compute_fibonacci_matrix_7003_injective {x y : Nat} (h : compute_fibonacci_matrix_7003 x = compute_fibonacci_matrix_7003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_7003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_7003 x = 7003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_7003_factor (x : Nat) : compute_fibonacci_matrix_7003 x = 7003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_7003]
  omega

/-- Divisibility: `7003` divides every value of `compute_fibonacci_matrix_7003`. -/
theorem compute_fibonacci_matrix_7003_dvd (x : Nat) : 7003 ∣ compute_fibonacci_matrix_7003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_7003]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_7003_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_7003 x ≤ compute_fibonacci_matrix_7003 y := by
  dsimp [compute_fibonacci_matrix_7003]
  omega

#guard compute_fibonacci_matrix_7003 0 == 7003
#guard compute_fibonacci_matrix_7003 1 == 14006
#guard compute_fibonacci_matrix_7003 2 == 21009
#eval compute_fibonacci_matrix_7003 2
