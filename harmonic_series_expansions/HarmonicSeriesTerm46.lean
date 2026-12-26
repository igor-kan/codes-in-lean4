/-! # harmonic series term (order 46)
Formal Lean 4 properties for `compute_harmonic_series_term_46` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 46) / 46`. -/
def compute_harmonic_series_term_46 (x : Nat) : Nat :=
  (x ^ 46) / 46

/-- At zero, `compute_harmonic_series_term_46 0` evaluates to `0` since `0 ^ 46 = 0`. -/
theorem compute_harmonic_series_term_46_zero : compute_harmonic_series_term_46 0 = 0 := by
  simp [compute_harmonic_series_term_46]

/-- The term is bounded above by the numerator `x ^ 46`. -/
theorem compute_harmonic_series_term_46_le_pow (x : Nat) : compute_harmonic_series_term_46 x ≤ x ^ 46 := by
  exact Nat.div_le_self (x ^ 46) 46

/-- `compute_harmonic_series_term_46` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_46_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_46 x ≤ compute_harmonic_series_term_46 y := by
  dsimp [compute_harmonic_series_term_46]
  have h1 : x ^ 46 / 46 * 46 ≤ x ^ 46 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 46) 46
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 46)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 46))

/-- Multiplying back by `46` never exceeds `x ^ 46`. -/
theorem compute_harmonic_series_term_46_mul_le (x : Nat) : 46 * compute_harmonic_series_term_46 x ≤ x ^ 46 := by
  exact Nat.mul_div_le (x ^ 46) 46

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_46 x` and remainder. -/
theorem compute_harmonic_series_term_46_div_add_mod (x : Nat) :
    46 * compute_harmonic_series_term_46 x + x ^ 46 % 46 = x ^ 46 := by
  exact Nat.div_add_mod (x ^ 46) 46

/-- Evaluation at `1` equals `1 / 46`. -/
theorem compute_harmonic_series_term_46_one : compute_harmonic_series_term_46 1 = 0 := by
  simp [compute_harmonic_series_term_46]

#guard compute_harmonic_series_term_46 0 == 0
#guard compute_harmonic_series_term_46 1 == 0
#eval compute_harmonic_series_term_46 1
