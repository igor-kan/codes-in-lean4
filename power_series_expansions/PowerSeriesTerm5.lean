/-! # power series term (order 5)
Formal Lean 4 properties for `compute_power_series_term_5` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 5) / 5`. -/
def compute_power_series_term_5 (x : Nat) : Nat :=
  (x ^ 5) / 5

/-- At zero, `compute_power_series_term_5 0` evaluates to `0` since `0 ^ 5 = 0`. -/
theorem compute_power_series_term_5_zero : compute_power_series_term_5 0 = 0 := by
  simp [compute_power_series_term_5]

/-- The term is bounded above by the numerator `x ^ 5`. -/
theorem compute_power_series_term_5_le_pow (x : Nat) : compute_power_series_term_5 x ≤ x ^ 5 := by
  exact Nat.div_le_self (x ^ 5) 5

/-- `compute_power_series_term_5` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_5_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_5 x ≤ compute_power_series_term_5 y := by
  dsimp [compute_power_series_term_5]
  have h1 : x ^ 5 / 5 * 5 ≤ x ^ 5 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 5) 5
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 5)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 5))

/-- Multiplying back by `5` never exceeds `x ^ 5`. -/
theorem compute_power_series_term_5_mul_le (x : Nat) : 5 * compute_power_series_term_5 x ≤ x ^ 5 := by
  exact Nat.mul_div_le (x ^ 5) 5

/-- Euclidean division identity linking quotient `compute_power_series_term_5 x` and remainder. -/
theorem compute_power_series_term_5_div_add_mod (x : Nat) :
    5 * compute_power_series_term_5 x + x ^ 5 % 5 = x ^ 5 := by
  exact Nat.div_add_mod (x ^ 5) 5

/-- Evaluation at `1` equals `1 / 5`. -/
theorem compute_power_series_term_5_one : compute_power_series_term_5 1 = 0 := by
  simp [compute_power_series_term_5]

#guard compute_power_series_term_5 0 == 0
#guard compute_power_series_term_5 1 == 0
#eval compute_power_series_term_5 1
