/-! # harmonic series term (order 26)
Formal Lean 4 properties for `compute_harmonic_series_term_26` in asymptotic bounds.
-/

/-- Evaluates the integer-scaled harmonic series term term `(x ^ 26) / 26`. -/
def compute_harmonic_series_term_26 (x : Nat) : Nat :=
  (x ^ 26) / 26

/-- At zero, `compute_harmonic_series_term_26 0` evaluates to `0` since `0 ^ 26 = 0`. -/
theorem compute_harmonic_series_term_26_zero : compute_harmonic_series_term_26 0 = 0 := by
  simp [compute_harmonic_series_term_26]

/-- The term is bounded above by the numerator `x ^ 26`. -/
theorem compute_harmonic_series_term_26_le_pow (x : Nat) : compute_harmonic_series_term_26 x ≤ x ^ 26 := by
  exact Nat.div_le_self (x ^ 26) 26

/-- `compute_harmonic_series_term_26` is monotone non-decreasing on `Nat`. -/
theorem compute_harmonic_series_term_26_mono {x y : Nat} (h : x ≤ y) : compute_harmonic_series_term_26 x ≤ compute_harmonic_series_term_26 y := by
  dsimp [compute_harmonic_series_term_26]
  have h1 : x ^ 26 / 26 * 26 ≤ x ^ 26 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 26) 26
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 26)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 26))

/-- Multiplying back by `26` never exceeds `x ^ 26`. -/
theorem compute_harmonic_series_term_26_mul_le (x : Nat) : 26 * compute_harmonic_series_term_26 x ≤ x ^ 26 := by
  exact Nat.mul_div_le (x ^ 26) 26

/-- Euclidean division identity linking quotient `compute_harmonic_series_term_26 x` and remainder. -/
theorem compute_harmonic_series_term_26_div_add_mod (x : Nat) :
    26 * compute_harmonic_series_term_26 x + x ^ 26 % 26 = x ^ 26 := by
  exact Nat.div_add_mod (x ^ 26) 26

/-- Evaluation at `1` equals `1 / 26`. -/
theorem compute_harmonic_series_term_26_one : compute_harmonic_series_term_26 1 = 0 := by
  simp [compute_harmonic_series_term_26]

#guard compute_harmonic_series_term_26 0 == 0
#guard compute_harmonic_series_term_26 1 == 0
#eval compute_harmonic_series_term_26 1
