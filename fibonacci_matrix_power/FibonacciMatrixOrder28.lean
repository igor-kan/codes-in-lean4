/-! # Fibonacci matrix power step (order 28)
Formal Lean 4 verification for `compute_fibonacci_matrix_28` in linear recurrences.
-/

/-- Linear recurrence model `x * 28 + 28` for Fibonacci matrix power step order 28. -/
def compute_fibonacci_matrix_28 (x : Nat) : Nat :=
  x * 28 + 28

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_28_pos (x : Nat) : compute_fibonacci_matrix_28 x > 0 := by
  dsimp [compute_fibonacci_matrix_28]
  omega

/-- Base value at zero equals `28`. -/
theorem compute_fibonacci_matrix_28_zero : compute_fibonacci_matrix_28 0 = 28 := by
  simp [compute_fibonacci_matrix_28]

/-- Constant-step recurrence `compute_fibonacci_matrix_28 (x + 1) = compute_fibonacci_matrix_28 x + 28`. -/
theorem compute_fibonacci_matrix_28_succ (x : Nat) : compute_fibonacci_matrix_28 (x + 1) = compute_fibonacci_matrix_28 x + 28 := by
  dsimp [compute_fibonacci_matrix_28]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_28_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_28 x < compute_fibonacci_matrix_28 y := by
  dsimp [compute_fibonacci_matrix_28]
  omega

/-- Injectivity of `compute_fibonacci_matrix_28` on `Nat`. -/
theorem compute_fibonacci_matrix_28_injective {x y : Nat} (h : compute_fibonacci_matrix_28 x = compute_fibonacci_matrix_28 y) : x = y := by
  dsimp [compute_fibonacci_matrix_28] at h
  omega

/-- Factorization `compute_fibonacci_matrix_28 x = 28 * (x + 1)`. -/
theorem compute_fibonacci_matrix_28_factor (x : Nat) : compute_fibonacci_matrix_28 x = 28 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_28]
  omega

/-- Divisibility: `28` divides every value of `compute_fibonacci_matrix_28`. -/
theorem compute_fibonacci_matrix_28_dvd (x : Nat) : 28 ∣ compute_fibonacci_matrix_28 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_28]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_fibonacci_matrix_28_mono {x y : Nat} (h : x ≤ y) : compute_fibonacci_matrix_28 x ≤ compute_fibonacci_matrix_28 y := by
  dsimp [compute_fibonacci_matrix_28]
  omega

#guard compute_fibonacci_matrix_28 0 == 28
#guard compute_fibonacci_matrix_28 1 == 56
#guard compute_fibonacci_matrix_28 2 == 84
#eval compute_fibonacci_matrix_28 2
