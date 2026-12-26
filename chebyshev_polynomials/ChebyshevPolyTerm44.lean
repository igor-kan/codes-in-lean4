/-! # Chebyshev polynomial (order 44)
Formal Lean 4 properties for `compute_chebyshev_poly_term_44` in polynomial approximation.
-/

/-- Evaluates the integer-scaled Chebyshev polynomial term `(x ^ 44) / 44`. -/
def compute_chebyshev_poly_term_44 (x : Nat) : Nat :=
  (x ^ 44) / 44

/-- At zero, `compute_chebyshev_poly_term_44 0` evaluates to `0` since `0 ^ 44 = 0`. -/
theorem compute_chebyshev_poly_term_44_zero : compute_chebyshev_poly_term_44 0 = 0 := by
  simp [compute_chebyshev_poly_term_44]

/-- The term is bounded above by the numerator `x ^ 44`. -/
theorem compute_chebyshev_poly_term_44_le_pow (x : Nat) : compute_chebyshev_poly_term_44 x ≤ x ^ 44 := by
  exact Nat.div_le_self (x ^ 44) 44

/-- `compute_chebyshev_poly_term_44` is monotone non-decreasing on `Nat`. -/
theorem compute_chebyshev_poly_term_44_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_poly_term_44 x ≤ compute_chebyshev_poly_term_44 y := by
  dsimp [compute_chebyshev_poly_term_44]
  have h1 : x ^ 44 / 44 * 44 ≤ x ^ 44 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 44) 44
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 44)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 44))

/-- Multiplying back by `44` never exceeds `x ^ 44`. -/
theorem compute_chebyshev_poly_term_44_mul_le (x : Nat) : 44 * compute_chebyshev_poly_term_44 x ≤ x ^ 44 := by
  exact Nat.mul_div_le (x ^ 44) 44

/-- Euclidean division identity linking quotient `compute_chebyshev_poly_term_44 x` and remainder. -/
theorem compute_chebyshev_poly_term_44_div_add_mod (x : Nat) :
    44 * compute_chebyshev_poly_term_44 x + x ^ 44 % 44 = x ^ 44 := by
  exact Nat.div_add_mod (x ^ 44) 44

/-- Evaluation at `1` equals `1 / 44`. -/
theorem compute_chebyshev_poly_term_44_one : compute_chebyshev_poly_term_44 1 = 0 := by
  simp [compute_chebyshev_poly_term_44]

#guard compute_chebyshev_poly_term_44 0 == 0
#guard compute_chebyshev_poly_term_44 1 == 0
#eval compute_chebyshev_poly_term_44 1
