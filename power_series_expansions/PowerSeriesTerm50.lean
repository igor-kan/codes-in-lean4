/-! # power series term (order 50)
Formal Lean 4 properties for `compute_power_series_term_50` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 50) / 50`. -/
def compute_power_series_term_50 (x : Nat) : Nat :=
  (x ^ 50) / 50

/-- At zero, `compute_power_series_term_50 0` evaluates to `0` since `0 ^ 50 = 0`. -/
theorem compute_power_series_term_50_zero : compute_power_series_term_50 0 = 0 := by
  simp [compute_power_series_term_50]

/-- The term is bounded above by the numerator `x ^ 50`. -/
theorem compute_power_series_term_50_le_pow (x : Nat) : compute_power_series_term_50 x ≤ x ^ 50 := by
  exact Nat.div_le_self (x ^ 50) 50

/-- `compute_power_series_term_50` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_50_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_50 x ≤ compute_power_series_term_50 y := by
  dsimp [compute_power_series_term_50]
  have h1 : x ^ 50 / 50 * 50 ≤ x ^ 50 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 50) 50
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 50)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 50))

/-- Multiplying back by `50` never exceeds `x ^ 50`. -/
theorem compute_power_series_term_50_mul_le (x : Nat) : 50 * compute_power_series_term_50 x ≤ x ^ 50 := by
  exact Nat.mul_div_le (x ^ 50) 50

/-- Euclidean division identity linking quotient `compute_power_series_term_50 x` and remainder. -/
theorem compute_power_series_term_50_div_add_mod (x : Nat) :
    50 * compute_power_series_term_50 x + x ^ 50 % 50 = x ^ 50 := by
  exact Nat.div_add_mod (x ^ 50) 50

/-- Evaluation at `1` equals `1 / 50`. -/
theorem compute_power_series_term_50_one : compute_power_series_term_50 1 = 0 := by
  simp [compute_power_series_term_50]

#guard compute_power_series_term_50 0 == 0
#guard compute_power_series_term_50 1 == 0
#eval compute_power_series_term_50 1
