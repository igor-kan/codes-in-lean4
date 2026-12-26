/-! # Chebyshev polynomial (order 14)
Formal Lean 4 properties for `compute_chebyshev_poly_term_14` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 14) / 14`. -/
def compute_chebyshev_poly_term_14 (x : Nat) : Nat :=
  (x ^ 14) / 14

/-- At zero, `compute_chebyshev_poly_term_14 0` evaluates to `0` since `0 ^ 14 = 0`. -/
theorem compute_chebyshev_poly_term_14_zero : compute_chebyshev_poly_term_14 0 = 0 := by
  simp [compute_chebyshev_poly_term_14]

/-- The term is bounded above by the numerator `x ^ 14`. -/
theorem compute_chebyshev_poly_term_14_le_pow (x : Nat) : compute_chebyshev_poly_term_14 x ≤ x ^ 14 := by
  exact Nat.div_le_self (x ^ 14) 14

/-- `compute_chebyshev_poly_term_14` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_14_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_14 x ≤ compute_chebyshev_poly_term_14 y := by
  dsimp [compute_chebyshev_poly_term_14]
  have h1 : x ^ 14 / 14 * 14 ≤ x ^ 14 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 14) 14
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 14)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 14))

/-- Multiplying back by `14` never exceeds `x ^ 14`. -/
theorem compute_chebyshev_poly_term_14_mul_le (x : Nat) : 14 * compute_chebyshev_poly_term_14 x ≤ x ^ 14 := by
  exact Nat.mul_div_le (x ^ 14) 14

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_14 x` and remainder. -/
theorem compute_chebyshev_poly_term_14_div_add_mod (x : Nat) :
    14 * compute_chebyshev_poly_term_14 x + x ^ 14 % 14 = x ^ 14 := by
  exact Nat.div_add_mod (x ^ 14) 14

/-- Evaluation at `1` equals `1 / 14`. -/
theorem compute_chebyshev_poly_term_14_one : compute_chebyshev_poly_term_14 1 = 0 := by
  simp [compute_chebyshev_poly_term_14]

#guard compute_chebyshev_poly_term_14 0 == 0
#guard compute_chebyshev_poly_term_14 1 == 0
#eval compute_chebyshev_poly_term_14 1
