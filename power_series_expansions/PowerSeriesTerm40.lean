/-! # power series term (order 40)
Formal Lean 4 properties for `compute_power_series_term_40` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 40) / 40`. -/
def compute_power_series_term_40 (x : Nat) : Nat :=
  (x ^ 40) / 40

/-- At zero, `compute_power_series_term_40 0` evaluates to `0` since `0 ^ 40 = 0`. -/
theorem compute_power_series_term_40_zero : compute_power_series_term_40 0 = 0 := by
  simp [compute_power_series_term_40]

/-- The term is bounded above by the numerator `x ^ 40`. -/
theorem compute_power_series_term_40_le_pow (x : Nat) : compute_power_series_term_40 x ≤ x ^ 40 := by
  exact Nat.div_le_self (x ^ 40) 40

/-- `compute_power_series_term_40` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_40_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_40 x ≤ compute_power_series_term_40 y := by
  dsimp [compute_power_series_term_40]
  have h1 : x ^ 40 / 40 * 40 ≤ x ^ 40 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 40) 40
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 40)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 40))

/-- Multiplying back by `40` never exceeds `x ^ 40`. -/
theorem compute_power_series_term_40_mul_le (x : Nat) : 40 * compute_power_series_term_40 x ≤ x ^ 40 := by
  exact Nat.mul_div_le (x ^ 40) 40

/-- Euclidean division identity linking quotient `compute_power_series_term_40 x` and remainder. -/
theorem compute_power_series_term_40_div_add_mod (x : Nat) :
    40 * compute_power_series_term_40 x + x ^ 40 % 40 = x ^ 40 := by
  exact Nat.div_add_mod (x ^ 40) 40

/-- Evaluation at `1` equals `1 / 40`. -/
theorem compute_power_series_term_40_one : compute_power_series_term_40 1 = 0 := by
  simp [compute_power_series_term_40]

#guard compute_power_series_term_40 0 == 0
#guard compute_power_series_term_40 1 == 0
#eval compute_power_series_term_40 1
