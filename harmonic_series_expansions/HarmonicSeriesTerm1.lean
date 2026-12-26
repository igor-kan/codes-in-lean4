/-! # harmonic series term (order 1)
Formal Lean 4 properties for `compute_harmonic_series_term_1` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 1) / 1`. -/
def compute_harmonic_series_term_1 (x : Nat) : Nat :=
  (x ^ 1) / 1

/-- At zero, `compute_harmonic_series_term_1 0` evaluates to `0` since `0 ^ 1 = 0`. -/
theorem compute_harmonic_series_term_1_zero : compute_harmonic_series_term_1 0 = 0 := by
  simp [compute_harmonic_series_term_1]

/-- The term is bounded above by the numerator `x ^ 1`. -/
theorem compute_harmonic_series_term_1_le_pow (x : Nat) : compute_harmonic_series_term_1 x ≤ x ^ 1 := by
  exact Nat.div_le_self (x ^ 1) 1

/-- `compute_harmonic_series_term_1` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_1_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_1 x ≤ compute_harmonic_series_term_1 y := by
  dsimp [compute_harmonic_series_term_1]
  have h1 : x ^ 1 / 1 * 1 ≤ x ^ 1 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 1) 1
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 1)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 1))

/-- Multiplying back by `1` never exceeds `x ^ 1`. -/
theorem compute_harmonic_series_term_1_mul_le (x : Nat) : 1 * compute_harmonic_series_term_1 x ≤ x ^ 1 := by
  exact Nat.mul_div_le (x ^ 1) 1

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_1 x` and remainder. -/
theorem compute_harmonic_series_term_1_div_add_mod (x : Nat) :
    1 * compute_harmonic_series_term_1 x + x ^ 1 % 1 = x ^ 1 := by
  exact Nat.div_add_mod (x ^ 1) 1

/-- Evaluation at `1` equals `1 / 1`. -/
theorem compute_harmonic_series_term_1_one : compute_harmonic_series_term_1 1 = 1 := by
  simp [compute_harmonic_series_term_1]

#guard compute_harmonic_series_term_1 0 == 0
#guard compute_harmonic_series_term_1 1 == 1
#eval compute_harmonic_series_term_1 1
