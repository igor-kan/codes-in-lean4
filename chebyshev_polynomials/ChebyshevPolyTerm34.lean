/-! # Chebyshev polynomial (order 34)
Formal Lean 4 properties for `compute_chebyshev_poly_term_34` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 34) / 34`. -/
def compute_chebyshev_poly_term_34 (x : Nat) : Nat :=
  (x ^ 34) / 34

/-- At zero, `compute_chebyshev_poly_term_34 0` evaluates to `0` since `0 ^ 34 = 0`. -/
theorem compute_chebyshev_poly_term_34_zero : compute_chebyshev_poly_term_34 0 = 0 := by
  simp [compute_chebyshev_poly_term_34]

/-- The term is bounded above by the numerator `x ^ 34`. -/
theorem compute_chebyshev_poly_term_34_le_pow (x : Nat) : compute_chebyshev_poly_term_34 x ≤ x ^ 34 := by
  exact Nat.div_le_self (x ^ 34) 34

/-- `compute_chebyshev_poly_term_34` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_34_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_34 x ≤ compute_chebyshev_poly_term_34 y := by
  dsimp [compute_chebyshev_poly_term_34]
  have h1 : x ^ 34 / 34 * 34 ≤ x ^ 34 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 34) 34
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 34)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 34))

/-- Multiplying back by `34` never exceeds `x ^ 34`. -/
theorem compute_chebyshev_poly_term_34_mul_le (x : Nat) : 34 * compute_chebyshev_poly_term_34 x ≤ x ^ 34 := by
  exact Nat.mul_div_le (x ^ 34) 34

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_34 x` and remainder. -/
theorem compute_chebyshev_poly_term_34_div_add_mod (x : Nat) :
    34 * compute_chebyshev_poly_term_34 x + x ^ 34 % 34 = x ^ 34 := by
  exact Nat.div_add_mod (x ^ 34) 34

/-- Evaluation at `1` equals `1 / 34`. -/
theorem compute_chebyshev_poly_term_34_one : compute_chebyshev_poly_term_34 1 = 0 := by
  simp [compute_chebyshev_poly_term_34]

#guard compute_chebyshev_poly_term_34 0 == 0
#guard compute_chebyshev_poly_term_34 1 == 0
#eval compute_chebyshev_poly_term_34 1
