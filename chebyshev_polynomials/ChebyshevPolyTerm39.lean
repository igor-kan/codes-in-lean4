/-! # Chebyshev polynomial (order 39)
Formal Lean 4 properties for `compute_chebyshev_poly_term_39` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 39) / 39`. -/
def compute_chebyshev_poly_term_39 (x : Nat) : Nat :=
  (x ^ 39) / 39

/-- At zero, `compute_chebyshev_poly_term_39 0` evaluates to `0` since `0 ^ 39 = 0`. -/
theorem compute_chebyshev_poly_term_39_zero : compute_chebyshev_poly_term_39 0 = 0 := by
  simp [compute_chebyshev_poly_term_39]

/-- The term is bounded above by the numerator `x ^ 39`. -/
theorem compute_chebyshev_poly_term_39_le_pow (x : Nat) : compute_chebyshev_poly_term_39 x ≤ x ^ 39 := by
  exact Nat.div_le_self (x ^ 39) 39

/-- `compute_chebyshev_poly_term_39` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_39_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_39 x ≤ compute_chebyshev_poly_term_39 y := by
  dsimp [compute_chebyshev_poly_term_39]
  have h1 : x ^ 39 / 39 * 39 ≤ x ^ 39 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 39) 39
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 39)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 39))

/-- Multiplying back by `39` never exceeds `x ^ 39`. -/
theorem compute_chebyshev_poly_term_39_mul_le (x : Nat) : 39 * compute_chebyshev_poly_term_39 x ≤ x ^ 39 := by
  exact Nat.mul_div_le (x ^ 39) 39

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_39 x` and remainder. -/
theorem compute_chebyshev_poly_term_39_div_add_mod (x : Nat) :
    39 * compute_chebyshev_poly_term_39 x + x ^ 39 % 39 = x ^ 39 := by
  exact Nat.div_add_mod (x ^ 39) 39

/-- Evaluation at `1` equals `1 / 39`. -/
theorem compute_chebyshev_poly_term_39_one : compute_chebyshev_poly_term_39 1 = 0 := by
  simp [compute_chebyshev_poly_term_39]

#guard compute_chebyshev_poly_term_39 0 == 0
#guard compute_chebyshev_poly_term_39 1 == 0
#eval compute_chebyshev_poly_term_39 1
