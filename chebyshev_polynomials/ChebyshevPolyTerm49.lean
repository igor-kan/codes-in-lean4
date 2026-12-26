/-! # Chebyshev polynomial (order 49)
Formal Lean 4 properties for `compute_chebyshev_poly_term_49` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 49) / 49`. -/
def compute_chebyshev_poly_term_49 (x : Nat) : Nat :=
  (x ^ 49) / 49

/-- At zero, `compute_chebyshev_poly_term_49 0` evaluates to `0` since `0 ^ 49 = 0`. -/
theorem compute_chebyshev_poly_term_49_zero : compute_chebyshev_poly_term_49 0 = 0 := by
  simp [compute_chebyshev_poly_term_49]

/-- The term is bounded above by the numerator `x ^ 49`. -/
theorem compute_chebyshev_poly_term_49_le_pow (x : Nat) : compute_chebyshev_poly_term_49 x ≤ x ^ 49 := by
  exact Nat.div_le_self (x ^ 49) 49

/-- `compute_chebyshev_poly_term_49` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_49_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_49 x ≤ compute_chebyshev_poly_term_49 y := by
  dsimp [compute_chebyshev_poly_term_49]
  have h1 : x ^ 49 / 49 * 49 ≤ x ^ 49 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 49) 49
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 49)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 49))

/-- Multiplying back by `49` never exceeds `x ^ 49`. -/
theorem compute_chebyshev_poly_term_49_mul_le (x : Nat) : 49 * compute_chebyshev_poly_term_49 x ≤ x ^ 49 := by
  exact Nat.mul_div_le (x ^ 49) 49

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_49 x` and remainder. -/
theorem compute_chebyshev_poly_term_49_div_add_mod (x : Nat) :
    49 * compute_chebyshev_poly_term_49 x + x ^ 49 % 49 = x ^ 49 := by
  exact Nat.div_add_mod (x ^ 49) 49

/-- Evaluation at `1` equals `1 / 49`. -/
theorem compute_chebyshev_poly_term_49_one : compute_chebyshev_poly_term_49 1 = 0 := by
  simp [compute_chebyshev_poly_term_49]

#guard compute_chebyshev_poly_term_49 0 == 0
#guard compute_chebyshev_poly_term_49 1 == 0
#eval compute_chebyshev_poly_term_49 1
