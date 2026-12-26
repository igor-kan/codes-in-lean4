/-! # Fibonacci matrix power step (order 14003)
Formal Lean 4 verification for `compute_fibonacci_matrix_14003` in linear recurrences.
-/

/-- Linear recurrence model `x * 14003 + 14003` for Fibonacci matrix power step order 14003. -/
def compute_fibonacci_matrix_14003 (x : Nat) : Nat :=
  x * 14003 + 14003

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_14003_pos (x : Nat) : compute_fibonacci_matrix_14003 x > 0 := by
  dsimp [compute_fibonacci_matrix_14003]
  omega

/-- Base value at zero equals `14003`. -/
theorem compute_fibonacci_matrix_14003_zero : compute_fibonacci_matrix_14003 0 = 14003 := by
  simp [compute_fibonacci_matrix_14003]

/-- Constant-step recurrence `compute_fibonacci_matrix_14003 (x + 1) = compute_fibonacci_matrix_14003 x + 14003`. -/
theorem compute_fibonacci_matrix_14003_succ (x : Nat) : compute_fibonacci_matrix_14003 (x + 1) = compute_fibonacci_matrix_14003 x + 14003 := by
  dsimp [compute_fibonacci_matrix_14003]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_14003_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_14003 x < compute_fibonacci_matrix_14003 y := by
  dsimp [compute_fibonacci_matrix_14003]
  omega

/-- Injectivity of `compute_fibonacci_matrix_14003` on `Nat`. -/
theorem compute_fibonacci_matrix_14003_injective {x y : Nat} (h : compute_fibonacci_matrix_14003 x = compute_fibonacci_matrix_14003 y) : x = y := by
  dsimp [compute_fibonacci_matrix_14003] at h
  omega

/-- Factorization `compute_fibonacci_matrix_14003 x = 14003 * (x + 1)`. -/
theorem compute_fibonacci_matrix_14003_factor (x : Nat) : compute_fibonacci_matrix_14003 x = 14003 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_14003]
  omega

/-- Divisibility: `14003` divides every value of `compute_fibonacci_matrix_14003`. -/
theorem compute_fibonacci_matrix_14003_dvd (x : Nat) : 14003 ∣ compute_fibonacci_matrix_14003 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_14003]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_14003_sum (x y : Nat) : compute_fibonacci_matrix_14003 x + compute_fibonacci_matrix_14003 y = (x + y) * 14003 + 28006 := by
  dsimp [compute_fibonacci_matrix_14003]
  omega

#guard compute_fibonacci_matrix_14003 0 == 14003
#guard compute_fibonacci_matrix_14003 1 == 28006
#guard compute_fibonacci_matrix_14003 2 == 42009
#eval compute_fibonacci_matrix_14003 2
