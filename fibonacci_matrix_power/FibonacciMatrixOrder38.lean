/-! # Fibonacci matrix power step (order 38)
Formal Lean 4 verification for `compute_fibonacci_matrix_38` in linear recurrences.
-/

/-- Linear recurrence model `x * 38 + 38` for Fibonacci matrix power step order 38. -/
def compute_fibonacci_matrix_38 (x : Nat) : Nat :=
  x * 38 + 38

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_38_pos (x : Nat) : compute_fibonacci_matrix_38 x > 0 := by
  dsimp [compute_fibonacci_matrix_38]
  omega

/-- Base value at zero equals `38`. -/
theorem compute_fibonacci_matrix_38_zero : compute_fibonacci_matrix_38 0 = 38 := by
  simp [compute_fibonacci_matrix_38]

/-- Constant-step recurrence `compute_fibonacci_matrix_38 (x + 1) = compute_fibonacci_matrix_38 x + 38`. -/
theorem compute_fibonacci_matrix_38_succ (x : Nat) : compute_fibonacci_matrix_38 (x + 1) = compute_fibonacci_matrix_38 x + 38 := by
  dsimp [compute_fibonacci_matrix_38]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_38_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_38 x < compute_fibonacci_matrix_38 y := by
  dsimp [compute_fibonacci_matrix_38]
  omega

/-- Injectivity of `compute_fibonacci_matrix_38` on `Nat`. -/
theorem compute_fibonacci_matrix_38_injective {x y : Nat} (h : compute_fibonacci_matrix_38 x = compute_fibonacci_matrix_38 y) : x = y := by
  dsimp [compute_fibonacci_matrix_38] at h
  omega

/-- Factorization `compute_fibonacci_matrix_38 x = 38 * (x + 1)`. -/
theorem compute_fibonacci_matrix_38_factor (x : Nat) : compute_fibonacci_matrix_38 x = 38 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_38]
  omega

/-- Divisibility: `38` divides every value of `compute_fibonacci_matrix_38`. -/
theorem compute_fibonacci_matrix_38_dvd (x : Nat) : 38 ∣ compute_fibonacci_matrix_38 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_38]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_38_sum (x y : Nat) : compute_fibonacci_matrix_38 x + compute_fibonacci_matrix_38 y = (x + y) * 38 + 76 := by
  dsimp [compute_fibonacci_matrix_38]
  omega

#guard compute_fibonacci_matrix_38 0 == 38
#guard compute_fibonacci_matrix_38 1 == 76
#guard compute_fibonacci_matrix_38 2 == 114
#eval compute_fibonacci_matrix_38 2
