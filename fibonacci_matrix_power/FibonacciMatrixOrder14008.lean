/-! # Fibonacci matrix power step (order 14008)
Formal Lean 4 verification for `compute_fibonacci_matrix_14008` in linear recurrences.
-/

/-- Linear recurrence model `x * 14008 + 14008` for Fibonacci matrix power step order 14008. -/
def compute_fibonacci_matrix_14008 (x : Nat) : Nat :=
  x * 14008 + 14008

/-- Positivity for every natural input. -/
theorem compute_fibonacci_matrix_14008_pos (x : Nat) : compute_fibonacci_matrix_14008 x > 0 := by
  dsimp [compute_fibonacci_matrix_14008]
  omega

/-- Base value at zero equals `14008`. -/
theorem compute_fibonacci_matrix_14008_zero : compute_fibonacci_matrix_14008 0 = 14008 := by
  simp [compute_fibonacci_matrix_14008]

/-- Constant-step recurrence `compute_fibonacci_matrix_14008 (x + 1) = compute_fibonacci_matrix_14008 x + 14008`. -/
theorem compute_fibonacci_matrix_14008_succ (x : Nat) : compute_fibonacci_matrix_14008 (x + 1) = compute_fibonacci_matrix_14008 x + 14008 := by
  dsimp [compute_fibonacci_matrix_14008]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_fibonacci_matrix_14008_strict_mono {x y : Nat} (h : x < y) : compute_fibonacci_matrix_14008 x < compute_fibonacci_matrix_14008 y := by
  dsimp [compute_fibonacci_matrix_14008]
  omega

/-- Injectivity of `compute_fibonacci_matrix_14008` on `Nat`. -/
theorem compute_fibonacci_matrix_14008_injective {x y : Nat} (h : compute_fibonacci_matrix_14008 x = compute_fibonacci_matrix_14008 y) : x = y := by
  dsimp [compute_fibonacci_matrix_14008] at h
  omega

/-- Factorization `compute_fibonacci_matrix_14008 x = 14008 * (x + 1)`. -/
theorem compute_fibonacci_matrix_14008_factor (x : Nat) : compute_fibonacci_matrix_14008 x = 14008 * (x + 1) := by
  dsimp [compute_fibonacci_matrix_14008]
  omega

/-- Divisibility: `14008` divides every value of `compute_fibonacci_matrix_14008`. -/
theorem compute_fibonacci_matrix_14008_dvd (x : Nat) : 14008 ∣ compute_fibonacci_matrix_14008 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_fibonacci_matrix_14008]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_fibonacci_matrix_14008_diff (x k : Nat) : compute_fibonacci_matrix_14008 (x + k) - compute_fibonacci_matrix_14008 x = k * 14008 := by
  dsimp [compute_fibonacci_matrix_14008]
  omega

#guard compute_fibonacci_matrix_14008 0 == 14008
#guard compute_fibonacci_matrix_14008 1 == 28016
#guard compute_fibonacci_matrix_14008 2 == 42024
#eval compute_fibonacci_matrix_14008 2
