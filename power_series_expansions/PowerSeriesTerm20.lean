/-! # power series term (order 20)
Formal Lean 4 properties for `compute_power_series_term_20` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 20) / 20`. -/
def compute_power_series_term_20 (x : Nat) : Nat :=
  (x ^ 20) / 20

/-- At zero, `compute_power_series_term_20 0` evaluates to `0` since `0 ^ 20 = 0`. -/
theorem compute_power_series_term_20_zero : compute_power_series_term_20 0 = 0 := by
  simp [compute_power_series_term_20]

/-- The term is bounded above by the numerator `x ^ 20`. -/
theorem compute_power_series_term_20_le_pow (x : Nat) : compute_power_series_term_20 x ≤ x ^ 20 := by
  exact Nat.div_le_self (x ^ 20) 20

/-- `compute_power_series_term_20` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_20_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_20 x ≤ compute_power_series_term_20 y := by
  dsimp [compute_power_series_term_20]
  have h1 : x ^ 20 / 20 * 20 ≤ x ^ 20 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 20) 20
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 20)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 20))

/-- Multiplying back by `20` never exceeds `x ^ 20`. -/
theorem compute_power_series_term_20_mul_le (x : Nat) : 20 * compute_power_series_term_20 x ≤ x ^ 20 := by
  exact Nat.mul_div_le (x ^ 20) 20

/-- Euclidean division identity linking quotient `compute_power_series_term_20 x` and remainder. -/
theorem compute_power_series_term_20_div_add_mod (x : Nat) :
    20 * compute_power_series_term_20 x + x ^ 20 % 20 = x ^ 20 := by
  exact Nat.div_add_mod (x ^ 20) 20

/-- Evaluation at `1` equals `1 / 20`. -/
theorem compute_power_series_term_20_one : compute_power_series_term_20 1 = 0 := by
  simp [compute_power_series_term_20]

#guard compute_power_series_term_20 0 == 0
#guard compute_power_series_term_20 1 == 0
#eval compute_power_series_term_20 1
