/-! # Fibonacci matrix power step (order 513)
Formal Lean 4 verification for `compute_fibonacci_matrix_513` in linear recurrences.
-/

/-- Linear recurrence model `x * 513 + 513` for Fibonacci matrix power step order 513. -/
def compute_fibonacci_matrix_513 (x : Nat) : Nat :=
  x * 513 + 513

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_513_pos (x : Nat) : compute_fibonacci_matrix_513 x > 0 := by
  dsimp [compute_fibonacci_matrix_513]
  omega

/-- Base value at zero equals `513`. -/
theorem compute_fibonacci_matrix_513_zero : compute_fibonacci_matrix_513 0 = 513 := by
  simp [compute_fibonacci_matrix_513]

/-- Constant-step recurrence `compute_fibonacci_matrix_513 (x + 1) = compute_fibonacci_matrix_513 x + 513`. -/
theorem compute_fibonacci_matrix_513_succ (x : Nat) : compute_fibonacci_matrix_513 (x + 1) = compute_fibonacci_matrix_513 x + 513 := by
  dsimp [compute_fibonacci_matrix_513]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_513_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_513 x < compute_fibonacci_matrix_513 y := by
  dsimp [compute_fibonacci_matrix_513]
  omega

/-- Injectivity of `compute_fibonacci_matrix_513` on `Nat`. -/
theorem compute_fibonacci_matrix_513_injective {x y : Nat} (h : compute_fibonacci_matrix_513 x = compute_fibonacci_matrix_513 y) : x = y := by
  dsimp [compute_fibonacci_matrix_513] at h
  omega

/-- Factorization `compute_fibonacci_matrix_513 x = 513 * (x + 1)`. -/
theorem compute_fibonacci_matrix_513_factor (x : Nat) : compute_fibonacci_matrix_513 x = 513 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_513]
  omega

/-- Divisibility: `513` divides every value of `compute_fibonacci_matrix_513`. -/
theorem compute_fibonacci_matrix_513_dvd (x : Nat) : 513 ∣ compute_fibonacci_matrix_513 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_513]
  omega

/-- Two-point sum linearity. -/
theorem compute_fibonacci_matrix_513_sum (x y : Nat) : compute_fibonacci_matrix_513 x + compute_fibonacci_matrix_513 y = (x + y) * 513 + 1026 := by
  dsimp [compute_fibonacci_matrix_513]
  omega

#guard compute_fibonacci_matrix_513 0 == 513
#guard compute_fibonacci_matrix_513 1 == 1026
#guard compute_fibonacci_matrix_513 2 == 1539
#eval compute_fibonacci_matrix_513 2
