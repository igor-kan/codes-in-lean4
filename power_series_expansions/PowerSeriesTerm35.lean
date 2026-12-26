/-! # power series term (order 35)
Formal Lean 4 properties for `compute_power_series_term_35` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 35) / 35`. -/
def compute_power_series_term_35 (x : Nat) : Nat :=
  (x ^ 35) / 35

/-- At zero, `compute_power_series_term_35 0` evaluates to `0` since `0 ^ 35 = 0`. -/
theorem compute_power_series_term_35_zero : compute_power_series_term_35 0 = 0 := by
  simp [compute_power_series_term_35]

/-- The term is bounded above by the numerator `x ^ 35`. -/
theorem compute_power_series_term_35_le_pow (x : Nat) : compute_power_series_term_35 x ≤ x ^ 35 := by
  exact Nat.div_le_self (x ^ 35) 35

/-- `compute_power_series_term_35` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_35_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_35 x ≤ compute_power_series_term_35 y := by
  dsimp [compute_power_series_term_35]
  have h1 : x ^ 35 / 35 * 35 ≤ x ^ 35 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 35) 35
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 35)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 35))

/-- Multiplying back by `35` never exceeds `x ^ 35`. -/
theorem compute_power_series_term_35_mul_le (x : Nat) : 35 * compute_power_series_term_35 x ≤ x ^ 35 := by
  exact Nat.mul_div_le (x ^ 35) 35

/-- Euclidean division identity linking quotient `compute_power_series_term_35 x` and remainder. -/
theorem compute_power_series_term_35_div_add_mod (x : Nat) :
    35 * compute_power_series_term_35 x + x ^ 35 % 35 = x ^ 35 := by
  exact Nat.div_add_mod (x ^ 35) 35

/-- Evaluation at `1` equals `1 / 35`. -/
theorem compute_power_series_term_35_one : compute_power_series_term_35 1 = 0 := by
  simp [compute_power_series_term_35]

#guard compute_power_series_term_35 0 == 0
#guard compute_power_series_term_35 1 == 0
#eval compute_power_series_term_35 1
