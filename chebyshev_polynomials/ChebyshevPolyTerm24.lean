/-! # Chebyshev polynomial (order 24)
Formal Lean 4 properties for `compute_chebyshev_poly_term_24` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 24) / 24`. -/
def compute_chebyshev_poly_term_24 (x : Nat) : Nat :=
  (x ^ 24) / 24

/-- At zero, `compute_chebyshev_poly_term_24 0` evaluates to `0` since `0 ^ 24 = 0`. -/
theorem compute_chebyshev_poly_term_24_zero : compute_chebyshev_poly_term_24 0 = 0 := by
  simp [compute_chebyshev_poly_term_24]

/-- The term is bounded above by the numerator `x ^ 24`. -/
theorem compute_chebyshev_poly_term_24_le_pow (x : Nat) : compute_chebyshev_poly_term_24 x ≤ x ^ 24 := by
  exact Nat.div_le_self (x ^ 24) 24

/-- `compute_chebyshev_poly_term_24` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_24_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_24 x ≤ compute_chebyshev_poly_term_24 y := by
  dsimp [compute_chebyshev_poly_term_24]
  have h1 : x ^ 24 / 24 * 24 ≤ x ^ 24 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 24) 24
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 24)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 24))

/-- Multiplying back by `24` never exceeds `x ^ 24`. -/
theorem compute_chebyshev_poly_term_24_mul_le (x : Nat) : 24 * compute_chebyshev_poly_term_24 x ≤ x ^ 24 := by
  exact Nat.mul_div_le (x ^ 24) 24

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_24 x` and remainder. -/
theorem compute_chebyshev_poly_term_24_div_add_mod (x : Nat) :
    24 * compute_chebyshev_poly_term_24 x + x ^ 24 % 24 = x ^ 24 := by
  exact Nat.div_add_mod (x ^ 24) 24

/-- Evaluation at `1` equals `1 / 24`. -/
theorem compute_chebyshev_poly_term_24_one : compute_chebyshev_poly_term_24 1 = 0 := by
  simp [compute_chebyshev_poly_term_24]

#guard compute_chebyshev_poly_term_24 0 == 0
#guard compute_chebyshev_poly_term_24 1 == 0
#eval compute_chebyshev_poly_term_24 1
