/-! # Chebyshev polynomial (order 9)
Formal Lean 4 properties for `compute_chebyshev_poly_term_9` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 9) / 9`. -/
def compute_chebyshev_poly_term_9 (x : Nat) : Nat :=
  (x ^ 9) / 9

/-- At zero, `compute_chebyshev_poly_term_9 0` evaluates to `0` since `0 ^ 9 = 0`. -/
theorem compute_chebyshev_poly_term_9_zero : compute_chebyshev_poly_term_9 0 = 0 := by
  simp [compute_chebyshev_poly_term_9]

/-- The term is bounded above by the numerator `x ^ 9`. -/
theorem compute_chebyshev_poly_term_9_le_pow (x : Nat) : compute_chebyshev_poly_term_9 x ≤ x ^ 9 := by
  exact Nat.div_le_self (x ^ 9) 9

/-- `compute_chebyshev_poly_term_9` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_9_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_9 x ≤ compute_chebyshev_poly_term_9 y := by
  dsimp [compute_chebyshev_poly_term_9]
  have h1 : x ^ 9 / 9 * 9 ≤ x ^ 9 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 9) 9
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 9)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 9))

/-- Multiplying back by `9` never exceeds `x ^ 9`. -/
theorem compute_chebyshev_poly_term_9_mul_le (x : Nat) : 9 * compute_chebyshev_poly_term_9 x ≤ x ^ 9 := by
  exact Nat.mul_div_le (x ^ 9) 9

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_9 x` and remainder. -/
theorem compute_chebyshev_poly_term_9_div_add_mod (x : Nat) :
    9 * compute_chebyshev_poly_term_9 x + x ^ 9 % 9 = x ^ 9 := by
  exact Nat.div_add_mod (x ^ 9) 9

/-- Evaluation at `1` equals `1 / 9`. -/
theorem compute_chebyshev_poly_term_9_one : compute_chebyshev_poly_term_9 1 = 0 := by
  simp [compute_chebyshev_poly_term_9]

#guard compute_chebyshev_poly_term_9 0 == 0
#guard compute_chebyshev_poly_term_9 1 == 0
#eval compute_chebyshev_poly_term_9 1
