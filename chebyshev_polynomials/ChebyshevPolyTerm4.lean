/-! # Chebyshev polynomial (order 4)
Formal Lean 4 properties for `compute_chebyshev_poly_term_4` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 4) / 4`. -/
def compute_chebyshev_poly_term_4 (x : Nat) : Nat :=
  (x ^ 4) / 4

/-- At zero, `compute_chebyshev_poly_term_4 0` evaluates to `0` since `0 ^ 4 = 0`. -/
theorem compute_chebyshev_poly_term_4_zero : compute_chebyshev_poly_term_4 0 = 0 := by
  simp [compute_chebyshev_poly_term_4]

/-- The term is bounded above by the numerator `x ^ 4`. -/
theorem compute_chebyshev_poly_term_4_le_pow (x : Nat) : compute_chebyshev_poly_term_4 x ≤ x ^ 4 := by
  exact Nat.div_le_self (x ^ 4) 4

/-- `compute_chebyshev_poly_term_4` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_4_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_4 x ≤ compute_chebyshev_poly_term_4 y := by
  dsimp [compute_chebyshev_poly_term_4]
  have h1 : x ^ 4 / 4 * 4 ≤ x ^ 4 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 4) 4
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 4)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 4))

/-- Multiplying back by `4` never exceeds `x ^ 4`. -/
theorem compute_chebyshev_poly_term_4_mul_le (x : Nat) : 4 * compute_chebyshev_poly_term_4 x ≤ x ^ 4 := by
  exact Nat.mul_div_le (x ^ 4) 4

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_4 x` and remainder. -/
theorem compute_chebyshev_poly_term_4_div_add_mod (x : Nat) :
    4 * compute_chebyshev_poly_term_4 x + x ^ 4 % 4 = x ^ 4 := by
  exact Nat.div_add_mod (x ^ 4) 4

/-- Evaluation at `1` equals `1 / 4`. -/
theorem compute_chebyshev_poly_term_4_one : compute_chebyshev_poly_term_4 1 = 0 := by
  simp [compute_chebyshev_poly_term_4]

#guard compute_chebyshev_poly_term_4 0 == 0
#guard compute_chebyshev_poly_term_4 1 == 0
#eval compute_chebyshev_poly_term_4 1
