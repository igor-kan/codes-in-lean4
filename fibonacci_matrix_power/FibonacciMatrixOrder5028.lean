/-! # Fibonacci matrix power step (order 5028)
Formal Lean 4 verification for `compute_fibonacci_matrix_5028` in linear recurrences.
-/

/-- Linear recurrence model `x * 5028 + 5028` for Fibonacci matrix power step order 5028. -/
def compute_fibonacci_matrix_5028 (x : Nat) : Nat :=
  x * 5028 + 5028

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_5028_pos (x : Nat) : compute_fibonacci_matrix_5028 x > 0 := by
  dsimp [compute_fibonacci_matrix_5028]
  omega

/-- Base value at zero equals `5028`. -/
theorem compute_fibonacci_matrix_5028_zero : compute_fibonacci_matrix_5028 0 = 5028 := by
  simp [compute_fibonacci_matrix_5028]

/-- Constant-step recurrence `compute_fibonacci_matrix_5028 (x + 1) = compute_fibonacci_matrix_5028 x + 5028`. -/
theorem compute_fibonacci_matrix_5028_succ (x : Nat) : compute_fibonacci_matrix_5028 (x + 1) = compute_fibonacci_matrix_5028 x + 5028 := by
  dsimp [compute_fibonacci_matrix_5028]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_5028_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_5028 x < compute_fibonacci_matrix_5028 y := by
  dsimp [compute_fibonacci_matrix_5028]
  omega

/-- Injectivity of `compute_fibonacci_matrix_5028` on `Nat`. -/
theorem compute_fibonacci_matrix_5028_injective {x y : Nat} (h : compute_fibonacci_matrix_5028 x = compute_fibonacci_matrix_5028 y) : x = y := by
  dsimp [compute_fibonacci_matrix_5028] at h
  omega

/-- Factorization `compute_fibonacci_matrix_5028 x = 5028 * (x + 1)`. -/
theorem compute_fibonacci_matrix_5028_factor (x : Nat) : compute_fibonacci_matrix_5028 x = 5028 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_5028]
  omega

/-- Divisibility: `5028` divides every value of `compute_fibonacci_matrix_5028`. -/
theorem compute_fibonacci_matrix_5028_dvd (x : Nat) : 5028 ∣ compute_fibonacci_matrix_5028 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_5028]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_5028_sum (x y : Nat) : compute_fibonacci_matrix_5028 x + compute_fibonacci_matrix_5028 y = (x + y) * 5028 + 10056 := by
  dsimp [compute_fibonacci_matrix_5028]
  omega

#guard compute_fibonacci_matrix_5028 0 == 5028
#guard compute_fibonacci_matrix_5028 1 == 10056
#guard compute_fibonacci_matrix_5028 2 == 15084
#eval compute_fibonacci_matrix_5028 2
