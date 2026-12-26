/-! # Fibonacci matrix power step (order 518)
Formal Lean 4 verification for `compute_fibonacci_matrix_518` in linear recurrences.
-/

/-- Linear recurrence model `x * 518 + 518` for Fibonacci matrix power step order 518. -/
def compute_fibonacci_matrix_518 (x : Nat) : Nat :=
  x * 518 + 518

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_518_pos (x : Nat) : compute_fibonacci_matrix_518 x > 0 := by
  dsimp [compute_fibonacci_matrix_518]
  omega

/-- Base value at zero equals `518`. -/
theorem compute_fibonacci_matrix_518_zero : compute_fibonacci_matrix_518 0 = 518 := by
  simp [compute_fibonacci_matrix_518]

/-- Constant-step recurrence `compute_fibonacci_matrix_518 (x + 1) = compute_fibonacci_matrix_518 x + 518`. -/
theorem compute_fibonacci_matrix_518_succ (x : Nat) : compute_fibonacci_matrix_518 (x + 1) = compute_fibonacci_matrix_518 x + 518 := by
  dsimp [compute_fibonacci_matrix_518]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_518_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_518 x < compute_fibonacci_matrix_518 y := by
  dsimp [compute_fibonacci_matrix_518]
  omega

/-- Injectivity of `compute_fibonacci_matrix_518` on `Nat`. -/
theorem compute_fibonacci_matrix_518_injective {x y : Nat} (h : compute_fibonacci_matrix_518 x = compute_fibonacci_matrix_518 y) : x = y := by
  dsimp [compute_fibonacci_matrix_518] at h
  omega

/-- Factorization `compute_fibonacci_matrix_518 x = 518 * (x + 1)`. -/
theorem compute_fibonacci_matrix_518_factor (x : Nat) : compute_fibonacci_matrix_518 x = 518 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_518]
  omega

/-- Divisibility: `518` divides every value of `compute_fibonacci_matrix_518`. -/
theorem compute_fibonacci_matrix_518_dvd (x : Nat) : 518 ∣ compute_fibonacci_matrix_518 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_518]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_518_diff (x k : Nat) : compute_fibonacci_matrix_518 (x + k) - compute_fibonacci_matrix_518 x = k * 518 := by
  dsimp [compute_fibonacci_matrix_518]
  omega

#guard compute_fibonacci_matrix_518 0 == 518
#guard compute_fibonacci_matrix_518 1 == 1036
#guard compute_fibonacci_matrix_518 2 == 1554
#eval compute_fibonacci_matrix_518 2
