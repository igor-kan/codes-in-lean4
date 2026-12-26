/-! # power series term (order 25)
Formal Lean 4 properties for `compute_power_series_term_25` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 25) / 25`. -/
def compute_power_series_term_25 (x : Nat) : Nat :=
  (x ^ 25) / 25

/-- At zero, `compute_power_series_term_25 0` evaluates to `0` since `0 ^ 25 = 0`. -/
theorem compute_power_series_term_25_zero : compute_power_series_term_25 0 = 0 := by
  simp [compute_power_series_term_25]

/-- The term is bounded above by the numerator `x ^ 25`. -/
theorem compute_power_series_term_25_le_pow (x : Nat) : compute_power_series_term_25 x ≤ x ^ 25 := by
  exact Nat.div_le_self (x ^ 25) 25

/-- `compute_power_series_term_25` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_25_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_25 x ≤ compute_power_series_term_25 y := by
  dsimp [compute_power_series_term_25]
  have h1 : x ^ 25 / 25 * 25 ≤ x ^ 25 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 25) 25
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 25)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 25))

/-- Multiplying back by `25` never exceeds `x ^ 25`. -/
theorem compute_power_series_term_25_mul_le (x : Nat) : 25 * compute_power_series_term_25 x ≤ x ^ 25 := by
  exact Nat.mul_div_le (x ^ 25) 25

/-- Euclidean division identity linking quotient `compute_power_series_term_25 x` and remainder. -/
theorem compute_power_series_term_25_div_add_mod (x : Nat) :
    25 * compute_power_series_term_25 x + x ^ 25 % 25 = x ^ 25 := by
  exact Nat.div_add_mod (x ^ 25) 25

/-- Evaluation at `1` equals `1 / 25`. -/
theorem compute_power_series_term_25_one : compute_power_series_term_25 1 = 0 := by
  simp [compute_power_series_term_25]

#guard compute_power_series_term_25 0 == 0
#guard compute_power_series_term_25 1 == 0
#eval compute_power_series_term_25 1
