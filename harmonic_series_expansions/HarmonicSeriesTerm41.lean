/-! # harmonic series term (order 41)
Formal Lean 4 properties for `compute_harmonic_series_term_41` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 41) / 41`. -/
def compute_harmonic_series_term_41 (x : Nat) : Nat :=
  (x ^ 41) / 41

/-- At zero, `compute_harmonic_series_term_41 0` evaluates to `0` since `0 ^ 41 = 0`. -/
theorem compute_harmonic_series_term_41_zero : compute_harmonic_series_term_41 0 = 0 := by
  simp [compute_harmonic_series_term_41]

/-- The term is bounded above by the numerator `x ^ 41`. -/
theorem compute_harmonic_series_term_41_le_pow (x : Nat) : compute_harmonic_series_term_41 x ≤ x ^ 41 := by
  exact Nat.div_le_self (x ^ 41) 41

/-- `compute_harmonic_series_term_41` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_41_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_41 x ≤ compute_harmonic_series_term_41 y := by
  dsimp [compute_harmonic_series_term_41]
  have h1 : x ^ 41 / 41 * 41 ≤ x ^ 41 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 41) 41
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 41)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 41))

/-- Multiplying back by `41` never exceeds `x ^ 41`. -/
theorem compute_harmonic_series_term_41_mul_le (x : Nat) : 41 * compute_harmonic_series_term_41 x ≤ x ^ 41 := by
  exact Nat.mul_div_le (x ^ 41) 41

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_41 x` and remainder. -/
theorem compute_harmonic_series_term_41_div_add_mod (x : Nat) :
    41 * compute_harmonic_series_term_41 x + x ^ 41 % 41 = x ^ 41 := by
  exact Nat.div_add_mod (x ^ 41) 41

/-- Evaluation at `1` equals `1 / 41`. -/
theorem compute_harmonic_series_term_41_one : compute_harmonic_series_term_41 1 = 0 := by
  simp [compute_harmonic_series_term_41]

#guard compute_harmonic_series_term_41 0 == 0
#guard compute_harmonic_series_term_41 1 == 0
#eval compute_harmonic_series_term_41 1
