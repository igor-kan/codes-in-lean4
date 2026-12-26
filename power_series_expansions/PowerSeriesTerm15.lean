/-! # power series term (order 15)
Formal Lean 4 properties for `compute_power_series_term_15` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 15) / 15`. -/
def compute_power_series_term_15 (x : Nat) : Nat :=
  (x ^ 15) / 15

/-- At zero, `compute_power_series_term_15 0` evaluates to `0` since `0 ^ 15 = 0`. -/
theorem compute_power_series_term_15_zero : compute_power_series_term_15 0 = 0 := by
  simp [compute_power_series_term_15]

/-- The term is bounded above by the numerator `x ^ 15`. -/
theorem compute_power_series_term_15_le_pow (x : Nat) : compute_power_series_term_15 x ≤ x ^ 15 := by
  exact Nat.div_le_self (x ^ 15) 15

/-- `compute_power_series_term_15` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_15_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_15 x ≤ compute_power_series_term_15 y := by
  dsimp [compute_power_series_term_15]
  have h1 : x ^ 15 / 15 * 15 ≤ x ^ 15 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 15) 15
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 15)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 15))

/-- Multiplying back by `15` never exceeds `x ^ 15`. -/
theorem compute_power_series_term_15_mul_le (x : Nat) : 15 * compute_power_series_term_15 x ≤ x ^ 15 := by
  exact Nat.mul_div_le (x ^ 15) 15

/-- Euclidean division identity linking quotient `compute_power_series_term_15 x` and remainder. -/
theorem compute_power_series_term_15_div_add_mod (x : Nat) :
    15 * compute_power_series_term_15 x + x ^ 15 % 15 = x ^ 15 := by
  exact Nat.div_add_mod (x ^ 15) 15

/-- Evaluation at `1` equals `1 / 15`. -/
theorem compute_power_series_term_15_one : compute_power_series_term_15 1 = 0 := by
  simp [compute_power_series_term_15]

#guard compute_power_series_term_15 0 == 0
#guard compute_power_series_term_15 1 == 0
#eval compute_power_series_term_15 1
