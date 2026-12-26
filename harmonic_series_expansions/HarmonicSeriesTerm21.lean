/-! # harmonic series term (order 21)
Formal Lean 4 properties for `compute_harmonic_series_term_21` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 21) / 21`. -/
def compute_harmonic_series_term_21 (x : Nat) : Nat :=
  (x ^ 21) / 21

/-- At zero, `compute_harmonic_series_term_21 0` evaluates to `0` since `0 ^ 21 = 0`. -/
theorem compute_harmonic_series_term_21_zero : compute_harmonic_series_term_21 0 = 0 := by
  simp [compute_harmonic_series_term_21]

/-- The term is bounded above by the numerator `x ^ 21`. -/
theorem compute_harmonic_series_term_21_le_pow (x : Nat) : compute_harmonic_series_term_21 x ≤ x ^ 21 := by
  exact Nat.div_le_self (x ^ 21) 21

/-- `compute_harmonic_series_term_21` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_21_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_21 x ≤ compute_harmonic_series_term_21 y := by
  dsimp [compute_harmonic_series_term_21]
  have h1 : x ^ 21 / 21 * 21 ≤ x ^ 21 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 21) 21
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 21)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 21))

/-- Multiplying back by `21` never exceeds `x ^ 21`. -/
theorem compute_harmonic_series_term_21_mul_le (x : Nat) : 21 * compute_harmonic_series_term_21 x ≤ x ^ 21 := by
  exact Nat.mul_div_le (x ^ 21) 21

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_21 x` and remainder. -/
theorem compute_harmonic_series_term_21_div_add_mod (x : Nat) :
    21 * compute_harmonic_series_term_21 x + x ^ 21 % 21 = x ^ 21 := by
  exact Nat.div_add_mod (x ^ 21) 21

/-- Evaluation at `1` equals `1 / 21`. -/
theorem compute_harmonic_series_term_21_one : compute_harmonic_series_term_21 1 = 0 := by
  simp [compute_harmonic_series_term_21]

#guard compute_harmonic_series_term_21 0 == 0
#guard compute_harmonic_series_term_21 1 == 0
#eval compute_harmonic_series_term_21 1
