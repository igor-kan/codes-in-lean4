/-! # power series term (order 30)
Formal Lean 4 properties for `compute_power_series_term_30` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 30) / 30`. -/
def compute_power_series_term_30 (x : Nat) : Nat :=
  (x ^ 30) / 30

/-- At zero, `compute_power_series_term_30 0` evaluates to `0` since `0 ^ 30 = 0`. -/
theorem compute_power_series_term_30_zero : compute_power_series_term_30 0 = 0 := by
  simp [compute_power_series_term_30]

/-- The term is bounded above by the numerator `x ^ 30`. -/
theorem compute_power_series_term_30_le_pow (x : Nat) : compute_power_series_term_30 x ≤ x ^ 30 := by
  exact Nat.div_le_self (x ^ 30) 30

/-- `compute_power_series_term_30` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_30_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_30 x ≤ compute_power_series_term_30 y := by
  dsimp [compute_power_series_term_30]
  have h1 : x ^ 30 / 30 * 30 ≤ x ^ 30 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 30) 30
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 30)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 30))

/-- Multiplying back by `30` never exceeds `x ^ 30`. -/
theorem compute_power_series_term_30_mul_le (x : Nat) : 30 * compute_power_series_term_30 x ≤ x ^ 30 := by
  exact Nat.mul_div_le (x ^ 30) 30

/-- Euclidean division identity linking quotient `compute_power_series_term_30 x` and remainder. -/
theorem compute_power_series_term_30_div_add_mod (x : Nat) :
    30 * compute_power_series_term_30 x + x ^ 30 % 30 = x ^ 30 := by
  exact Nat.div_add_mod (x ^ 30) 30

/-- Evaluation at `1` equals `1 / 30`. -/
theorem compute_power_series_term_30_one : compute_power_series_term_30 1 = 0 := by
  simp [compute_power_series_term_30]

#guard compute_power_series_term_30 0 == 0
#guard compute_power_series_term_30 1 == 0
#eval compute_power_series_term_30 1
