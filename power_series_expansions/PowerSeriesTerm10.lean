/-! # power series term (order 10)
Formal Lean 4 properties for `compute_power_series_term_10` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 10) / 10`. -/
def compute_power_series_term_10 (x : Nat) : Nat :=
  (x ^ 10) / 10

/-- At zero, `compute_power_series_term_10 0` evaluates to `0` since `0 ^ 10 = 0`. -/
theorem compute_power_series_term_10_zero : compute_power_series_term_10 0 = 0 := by
  simp [compute_power_series_term_10]

/-- The term is bounded above by the numerator `x ^ 10`. -/
theorem compute_power_series_term_10_le_pow (x : Nat) : compute_power_series_term_10 x ≤ x ^ 10 := by
  exact Nat.div_le_self (x ^ 10) 10

/-- `compute_power_series_term_10` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_10_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_10 x ≤ compute_power_series_term_10 y := by
  dsimp [compute_power_series_term_10]
  have h1 : x ^ 10 / 10 * 10 ≤ x ^ 10 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 10) 10
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 10)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 10))

/-- Multiplying back by `10` never exceeds `x ^ 10`. -/
theorem compute_power_series_term_10_mul_le (x : Nat) : 10 * compute_power_series_term_10 x ≤ x ^ 10 := by
  exact Nat.mul_div_le (x ^ 10) 10

/-- Euclidean division identity linking quotient `compute_power_series_term_10 x` and remainder. -/
theorem compute_power_series_term_10_div_add_mod (x : Nat) :
    10 * compute_power_series_term_10 x + x ^ 10 % 10 = x ^ 10 := by
  exact Nat.div_add_mod (x ^ 10) 10

/-- Evaluation at `1` equals `1 / 10`. -/
theorem compute_power_series_term_10_one : compute_power_series_term_10 1 = 0 := by
  simp [compute_power_series_term_10]

#guard compute_power_series_term_10 0 == 0
#guard compute_power_series_term_10 1 == 0
#eval compute_power_series_term_10 1
