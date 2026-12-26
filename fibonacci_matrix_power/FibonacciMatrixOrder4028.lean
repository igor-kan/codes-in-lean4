/-! # Fibonacci matrix power step (order 4028)
Formal Lean 4 verification for `compute_fibonacci_matrix_4028` in linear recurrences.
-/

/-- Linear recurrence model `x * 4028 + 4028` for Fibonacci matrix power step order 4028. -/
def compute_fibonacci_matrix_4028 (x : Nat) : Nat :=
  x * 4028 + 4028

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_4028_pos (x : Nat) : compute_fibonacci_matrix_4028 x > 0 := by
  dsimp [compute_fibonacci_matrix_4028]
  omega

/-- Base value at zero equals `4028`. -/
theorem compute_fibonacci_matrix_4028_zero : compute_fibonacci_matrix_4028 0 = 4028 := by
  simp [compute_fibonacci_matrix_4028]

/-- Constant-step recurrence `compute_fibonacci_matrix_4028 (x + 1) = compute_fibonacci_matrix_4028 x + 4028`. -/
theorem compute_fibonacci_matrix_4028_succ (x : Nat) : compute_fibonacci_matrix_4028 (x + 1) = compute_fibonacci_matrix_4028 x + 4028 := by
  dsimp [compute_fibonacci_matrix_4028]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_4028_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_4028 x < compute_fibonacci_matrix_4028 y := by
  dsimp [compute_fibonacci_matrix_4028]
  omega

/-- Injectivity of `compute_fibonacci_matrix_4028` on `Nat`. -/
theorem compute_fibonacci_matrix_4028_injective {x y : Nat} (h : compute_fibonacci_matrix_4028 x = compute_fibonacci_matrix_4028 y) : x = y := by
  dsimp [compute_fibonacci_matrix_4028] at h
  omega

/-- Factorization `compute_fibonacci_matrix_4028 x = 4028 * (x + 1)`. -/
theorem compute_fibonacci_matrix_4028_factor (x : Nat) : compute_fibonacci_matrix_4028 x = 4028 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_4028]
  omega

/-- Divisibility: `4028` divides every value of `compute_fibonacci_matrix_4028`. -/
theorem compute_fibonacci_matrix_4028_dvd (x : Nat) : 4028 ∣ compute_fibonacci_matrix_4028 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_4028]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_4028_sum (x y : Nat) : compute_fibonacci_matrix_4028 x + compute_fibonacci_matrix_4028 y = (x + y) * 4028 + 8056 := by
  dsimp [compute_fibonacci_matrix_4028]
  omega

#guard compute_fibonacci_matrix_4028 0 == 4028
#guard compute_fibonacci_matrix_4028 1 == 8056
#guard compute_fibonacci_matrix_4028 2 == 12084
#eval compute_fibonacci_matrix_4028 2
