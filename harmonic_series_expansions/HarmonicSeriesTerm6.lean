/-! # harmonic series term (order 6)
Formal Lean 4 properties for `compute_harmonic_series_term_6` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 6) / 6`. -/
def compute_harmonic_series_term_6 (x : Nat) : Nat :=
  (x ^ 6) / 6

/-- At zero, `compute_harmonic_series_term_6 0` evaluates to `0` since `0 ^ 6 = 0`. -/
theorem compute_harmonic_series_term_6_zero : compute_harmonic_series_term_6 0 = 0 := by
  simp [compute_harmonic_series_term_6]

/-- The term is bounded above by the numerator `x ^ 6`. -/
theorem compute_harmonic_series_term_6_le_pow (x : Nat) : compute_harmonic_series_term_6 x ≤ x ^ 6 := by
  exact Nat.div_le_self (x ^ 6) 6

/-- `compute_harmonic_series_term_6` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_6_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_6 x ≤ compute_harmonic_series_term_6 y := by
  dsimp [compute_harmonic_series_term_6]
  have h1 : x ^ 6 / 6 * 6 ≤ x ^ 6 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 6) 6
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 6)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 6))

/-- Multiplying back by `6` never exceeds `x ^ 6`. -/
theorem compute_harmonic_series_term_6_mul_le (x : Nat) : 6 * compute_harmonic_series_term_6 x ≤ x ^ 6 := by
  exact Nat.mul_div_le (x ^ 6) 6

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_6 x` and remainder. -/
theorem compute_harmonic_series_term_6_div_add_mod (x : Nat) :
    6 * compute_harmonic_series_term_6 x + x ^ 6 % 6 = x ^ 6 := by
  exact Nat.div_add_mod (x ^ 6) 6

/-- Evaluation at `1` equals `1 / 6`. -/
theorem compute_harmonic_series_term_6_one : compute_harmonic_series_term_6 1 = 0 := by
  simp [compute_harmonic_series_term_6]

#guard compute_harmonic_series_term_6 0 == 0
#guard compute_harmonic_series_term_6 1 == 0
#eval compute_harmonic_series_term_6 1
