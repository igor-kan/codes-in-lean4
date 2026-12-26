/-! # Chebyshev polynomial (order 29)
Formal Lean 4 properties for `compute_chebyshev_poly_term_29` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 29) / 29`. -/
def compute_chebyshev_poly_term_29 (x : Nat) : Nat :=
  (x ^ 29) / 29

/-- At zero, `compute_chebyshev_poly_term_29 0` evaluates to `0` since `0 ^ 29 = 0`. -/
theorem compute_chebyshev_poly_term_29_zero : compute_chebyshev_poly_term_29 0 = 0 := by
  simp [compute_chebyshev_poly_term_29]

/-- The term is bounded above by the numerator `x ^ 29`. -/
theorem compute_chebyshev_poly_term_29_le_pow (x : Nat) : compute_chebyshev_poly_term_29 x ≤ x ^ 29 := by
  exact Nat.div_le_self (x ^ 29) 29

/-- `compute_chebyshev_poly_term_29` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_29_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_29 x ≤ compute_chebyshev_poly_term_29 y := by
  dsimp [compute_chebyshev_poly_term_29]
  have h1 : x ^ 29 / 29 * 29 ≤ x ^ 29 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 29) 29
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 29)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 29))

/-- Multiplying back by `29` never exceeds `x ^ 29`. -/
theorem compute_chebyshev_poly_term_29_mul_le (x : Nat) : 29 * compute_chebyshev_poly_term_29 x ≤ x ^ 29 := by
  exact Nat.mul_div_le (x ^ 29) 29

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_29 x` and remainder. -/
theorem compute_chebyshev_poly_term_29_div_add_mod (x : Nat) :
    29 * compute_chebyshev_poly_term_29 x + x ^ 29 % 29 = x ^ 29 := by
  exact Nat.div_add_mod (x ^ 29) 29

/-- Evaluation at `1` equals `1 / 29`. -/
theorem compute_chebyshev_poly_term_29_one : compute_chebyshev_poly_term_29 1 = 0 := by
  simp [compute_chebyshev_poly_term_29]

#guard compute_chebyshev_poly_term_29 0 == 0
#guard compute_chebyshev_poly_term_29 1 == 0
#eval compute_chebyshev_poly_term_29 1
