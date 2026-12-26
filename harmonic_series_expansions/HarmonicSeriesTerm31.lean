/-! # harmonic series term (order 31)
Formal Lean 4 properties for `compute_harmonic_series_term_31` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 31) / 31`. -/
def compute_harmonic_series_term_31 (x : Nat) : Nat :=
  (x ^ 31) / 31

/-- At zero, `compute_harmonic_series_term_31 0` evaluates to `0` since `0 ^ 31 = 0`. -/
theorem compute_harmonic_series_term_31_zero : compute_harmonic_series_term_31 0 = 0 := by
  simp [compute_harmonic_series_term_31]

/-- The term is bounded above by the numerator `x ^ 31`. -/
theorem compute_harmonic_series_term_31_le_pow (x : Nat) : compute_harmonic_series_term_31 x ≤ x ^ 31 := by
  exact Nat.div_le_self (x ^ 31) 31

/-- `compute_harmonic_series_term_31` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_31_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_31 x ≤ compute_harmonic_series_term_31 y := by
  dsimp [compute_harmonic_series_term_31]
  have h1 : x ^ 31 / 31 * 31 ≤ x ^ 31 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 31) 31
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 31)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 31))

/-- Multiplying back by `31` never exceeds `x ^ 31`. -/
theorem compute_harmonic_series_term_31_mul_le (x : Nat) : 31 * compute_harmonic_series_term_31 x ≤ x ^ 31 := by
  exact Nat.mul_div_le (x ^ 31) 31

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_31 x` and remainder. -/
theorem compute_harmonic_series_term_31_div_add_mod (x : Nat) :
    31 * compute_harmonic_series_term_31 x + x ^ 31 % 31 = x ^ 31 := by
  exact Nat.div_add_mod (x ^ 31) 31

/-- Evaluation at `1` equals `1 / 31`. -/
theorem compute_harmonic_series_term_31_one : compute_harmonic_series_term_31 1 = 0 := by
  simp [compute_harmonic_series_term_31]

#guard compute_harmonic_series_term_31 0 == 0
#guard compute_harmonic_series_term_31 1 == 0
#eval compute_harmonic_series_term_31 1
