/-! # harmonic series term (order 36)
Formal Lean 4 properties for `compute_harmonic_series_term_36` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 36) / 36`. -/
def compute_harmonic_series_term_36 (x : Nat) : Nat :=
  (x ^ 36) / 36

/-- At zero, `compute_harmonic_series_term_36 0` evaluates to `0` since `0 ^ 36 = 0`. -/
theorem compute_harmonic_series_term_36_zero : compute_harmonic_series_term_36 0 = 0 := by
  simp [compute_harmonic_series_term_36]

/-- The term is bounded above by the numerator `x ^ 36`. -/
theorem compute_harmonic_series_term_36_le_pow (x : Nat) : compute_harmonic_series_term_36 x ≤ x ^ 36 := by
  exact Nat.div_le_self (x ^ 36) 36

/-- `compute_harmonic_series_term_36` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_36_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_36 x ≤ compute_harmonic_series_term_36 y := by
  dsimp [compute_harmonic_series_term_36]
  have h1 : x ^ 36 / 36 * 36 ≤ x ^ 36 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 36) 36
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 36)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 36))

/-- Multiplying back by `36` never exceeds `x ^ 36`. -/
theorem compute_harmonic_series_term_36_mul_le (x : Nat) : 36 * compute_harmonic_series_term_36 x ≤ x ^ 36 := by
  exact Nat.mul_div_le (x ^ 36) 36

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_36 x` and remainder. -/
theorem compute_harmonic_series_term_36_div_add_mod (x : Nat) :
    36 * compute_harmonic_series_term_36 x + x ^ 36 % 36 = x ^ 36 := by
  exact Nat.div_add_mod (x ^ 36) 36

/-- Evaluation at `1` equals `1 / 36`. -/
theorem compute_harmonic_series_term_36_one : compute_harmonic_series_term_36 1 = 0 := by
  simp [compute_harmonic_series_term_36]

#guard compute_harmonic_series_term_36 0 == 0
#guard compute_harmonic_series_term_36 1 == 0
#eval compute_harmonic_series_term_36 1
