/-! # harmonic series term (order 16)
Formal Lean 4 properties for `compute_harmonic_series_term_16` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 16) / 16`. -/
def compute_harmonic_series_term_16 (x : Nat) : Nat :=
  (x ^ 16) / 16

/-- At zero, `compute_harmonic_series_term_16 0` evaluates to `0` since `0 ^ 16 = 0`. -/
theorem compute_harmonic_series_term_16_zero : compute_harmonic_series_term_16 0 = 0 := by
  simp [compute_harmonic_series_term_16]

/-- The term is bounded above by the numerator `x ^ 16`. -/
theorem compute_harmonic_series_term_16_le_pow (x : Nat) : compute_harmonic_series_term_16 x ≤ x ^ 16 := by
  exact Nat.div_le_self (x ^ 16) 16

/-- `compute_harmonic_series_term_16` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_16_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_16 x ≤ compute_harmonic_series_term_16 y := by
  dsimp [compute_harmonic_series_term_16]
  have h1 : x ^ 16 / 16 * 16 ≤ x ^ 16 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 16) 16
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 16)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 16))

/-- Multiplying back by `16` never exceeds `x ^ 16`. -/
theorem compute_harmonic_series_term_16_mul_le (x : Nat) : 16 * compute_harmonic_series_term_16 x ≤ x ^ 16 := by
  exact Nat.mul_div_le (x ^ 16) 16

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_16 x` and remainder. -/
theorem compute_harmonic_series_term_16_div_add_mod (x : Nat) :
    16 * compute_harmonic_series_term_16 x + x ^ 16 % 16 = x ^ 16 := by
  exact Nat.div_add_mod (x ^ 16) 16

/-- Evaluation at `1` equals `1 / 16`. -/
theorem compute_harmonic_series_term_16_one : compute_harmonic_series_term_16 1 = 0 := by
  simp [compute_harmonic_series_term_16]

#guard compute_harmonic_series_term_16 0 == 0
#guard compute_harmonic_series_term_16 1 == 0
#eval compute_harmonic_series_term_16 1
