/-! # Chebyshev polynomial (order 19)
Formal Lean 4 properties for `compute_chebyshev_poly_term_19` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 19) / 19`. -/
def compute_chebyshev_poly_term_19 (x : Nat) : Nat :=
  (x ^ 19) / 19

/-- At zero, `compute_chebyshev_poly_term_19 0` evaluates to `0` since `0 ^ 19 = 0`. -/
theorem compute_chebyshev_poly_term_19_zero : compute_chebyshev_poly_term_19 0 = 0 := by
  simp [compute_chebyshev_poly_term_19]

/-- The term is bounded above by the numerator `x ^ 19`. -/
theorem compute_chebyshev_poly_term_19_le_pow (x : Nat) : compute_chebyshev_poly_term_19 x ≤ x ^ 19 := by
  exact Nat.div_le_self (x ^ 19) 19

/-- `compute_chebyshev_poly_term_19` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_19_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_19 x ≤ compute_chebyshev_poly_term_19 y := by
  dsimp [compute_chebyshev_poly_term_19]
  have h1 : x ^ 19 / 19 * 19 ≤ x ^ 19 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 19) 19
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 19)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 19))

/-- Multiplying back by `19` never exceeds `x ^ 19`. -/
theorem compute_chebyshev_poly_term_19_mul_le (x : Nat) : 19 * compute_chebyshev_poly_term_19 x ≤ x ^ 19 := by
  exact Nat.mul_div_le (x ^ 19) 19

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_19 x` and remainder. -/
theorem compute_chebyshev_poly_term_19_div_add_mod (x : Nat) :
    19 * compute_chebyshev_poly_term_19 x + x ^ 19 % 19 = x ^ 19 := by
  exact Nat.div_add_mod (x ^ 19) 19

/-- Evaluation at `1` equals `1 / 19`. -/
theorem compute_chebyshev_poly_term_19_one : compute_chebyshev_poly_term_19 1 = 0 := by
  simp [compute_chebyshev_poly_term_19]

#guard compute_chebyshev_poly_term_19 0 == 0
#guard compute_chebyshev_poly_term_19 1 == 0
#eval compute_chebyshev_poly_term_19 1
