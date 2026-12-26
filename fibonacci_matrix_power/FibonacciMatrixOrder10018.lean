/-! # Fibonacci matrix power step (order 10018)
Formal Lean 4 verification for `compute_fibonacci_matrix_10018` in linear recurrences.
-/

/-- Linear recurrence model `x * 10018 + 10018` for Fibonacci matrix power step order 10018. -/
def compute_fibonacci_matrix_10018 (x : Nat) : Nat :=
  x * 10018 + 10018

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_10018_pos (x : Nat) : compute_fibonacci_matrix_10018 x > 0 := by
  dsimp [compute_fibonacci_matrix_10018]
  omega

/-- Base value at zero equals `10018`. -/
theorem compute_fibonacci_matrix_10018_zero : compute_fibonacci_matrix_10018 0 = 10018 := by
  simp [compute_fibonacci_matrix_10018]

/-- Constant-step recurrence `compute_fibonacci_matrix_10018 (x + 1) = compute_fibonacci_matrix_10018 x + 10018`. -/
theorem compute_fibonacci_matrix_10018_succ (x : Nat) : compute_fibonacci_matrix_10018 (x + 1) = compute_fibonacci_matrix_10018 x + 10018 := by
  dsimp [compute_fibonacci_matrix_10018]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_10018_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_10018 x < compute_fibonacci_matrix_10018 y := by
  dsimp [compute_fibonacci_matrix_10018]
  omega

/-- Injectivity of `compute_fibonacci_matrix_10018` on `Nat`. -/
theorem compute_fibonacci_matrix_10018_injective {x y : Nat} (h : compute_fibonacci_matrix_10018 x = compute_fibonacci_matrix_10018 y) : x = y := by
  dsimp [compute_fibonacci_matrix_10018] at h
  omega

/-- Factorization `compute_fibonacci_matrix_10018 x = 10018 * (x + 1)`. -/
theorem compute_fibonacci_matrix_10018_factor (x : Nat) : compute_fibonacci_matrix_10018 x = 10018 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_10018]
  omega

/-- Divisibility: `10018` divides every value of `compute_fibonacci_matrix_10018`. -/
theorem compute_fibonacci_matrix_10018_dvd (x : Nat) : 10018 ∣ compute_fibonacci_matrix_10018 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_10018]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_10018_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_10018 x ≤ compute_fibonacci_matrix_10018 y := by
  dsimp [compute_fibonacci_matrix_10018]
  omega

#guard compute_fibonacci_matrix_10018 0 == 10018
#guard compute_fibonacci_matrix_10018 1 == 20036
#guard compute_fibonacci_matrix_10018 2 == 30054
#eval compute_fibonacci_matrix_10018 2
