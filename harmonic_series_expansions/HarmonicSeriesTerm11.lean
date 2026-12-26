/-! # harmonic series term (order 11)
Formal Lean 4 properties for `compute_harmonic_series_term_11` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 11) / 11`. -/
def compute_harmonic_series_term_11 (x : Nat) : Nat :=
  (x ^ 11) / 11

/-- At zero, `compute_harmonic_series_term_11 0` evaluates to `0` since `0 ^ 11 = 0`. -/
theorem compute_harmonic_series_term_11_zero : compute_harmonic_series_term_11 0 = 0 := by
  simp [compute_harmonic_series_term_11]

/-- The term is bounded above by the numerator `x ^ 11`. -/
theorem compute_harmonic_series_term_11_le_pow (x : Nat) : compute_harmonic_series_term_11 x ≤ x ^ 11 := by
  exact Nat.div_le_self (x ^ 11) 11

/-- `compute_harmonic_series_term_11` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_11_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_11 x ≤ compute_harmonic_series_term_11 y := by
  dsimp [compute_harmonic_series_term_11]
  have h1 : x ^ 11 / 11 * 11 ≤ x ^ 11 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 11) 11
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 11)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 11))

/-- Multiplying back by `11` never exceeds `x ^ 11`. -/
theorem compute_harmonic_series_term_11_mul_le (x : Nat) : 11 * compute_harmonic_series_term_11 x ≤ x ^ 11 := by
  exact Nat.mul_div_le (x ^ 11) 11

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_11 x` and remainder. -/
theorem compute_harmonic_series_term_11_div_add_mod (x : Nat) :
    11 * compute_harmonic_series_term_11 x + x ^ 11 % 11 = x ^ 11 := by
  exact Nat.div_add_mod (x ^ 11) 11

/-- Evaluation at `1` equals `1 / 11`. -/
theorem compute_harmonic_series_term_11_one : compute_harmonic_series_term_11 1 = 0 := by
  simp [compute_harmonic_series_term_11]

#guard compute_harmonic_series_term_11 0 == 0
#guard compute_harmonic_series_term_11 1 == 0
#eval compute_harmonic_series_term_11 1
