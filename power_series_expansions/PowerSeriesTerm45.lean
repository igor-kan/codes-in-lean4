/-! # power series term (order 45)
Formal Lean 4 properties for `compute_power_series_term_45` in analytic expansion.
-/

/-- Evaluates the integer-scaled power series term term `(x ^ 45) / 45`. -/
def compute_power_series_term_45 (x : Nat) : Nat :=
  (x ^ 45) / 45

/-- At zero, `compute_power_series_term_45 0` evaluates to `0` since `0 ^ 45 = 0`. -/
theorem compute_power_series_term_45_zero : compute_power_series_term_45 0 = 0 := by
  simp [compute_power_series_term_45]

/-- The term is bounded above by the numerator `x ^ 45`. -/
theorem compute_power_series_term_45_le_pow (x : Nat) : compute_power_series_term_45 x ≤ x ^ 45 := by
  exact Nat.div_le_self (x ^ 45) 45

/-- `compute_power_series_term_45` is monotone non-decreasing on `Nat`. -/
theorem compute_power_series_term_45_mono {x y : Nat} (h : x ≤ y) : compute_power_series_term_45 x ≤ compute_power_series_term_45 y := by
  dsimp [compute_power_series_term_45]
  have h1 : x ^ 45 / 45 * 45 ≤ x ^ 45 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 45) 45
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 45)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 45))

/-- Multiplying back by `45` never exceeds `x ^ 45`. -/
theorem compute_power_series_term_45_mul_le (x : Nat) : 45 * compute_power_series_term_45 x ≤ x ^ 45 := by
  exact Nat.mul_div_le (x ^ 45) 45

/-- Euclidean division identity linking quotient `compute_power_series_term_45 x` and remainder. -/
theorem compute_power_series_term_45_div_add_mod (x : Nat) :
    45 * compute_power_series_term_45 x + x ^ 45 % 45 = x ^ 45 := by
  exact Nat.div_add_mod (x ^ 45) 45

/-- Evaluation at `1` equals `1 / 45`. -/
theorem compute_power_series_term_45_one : compute_power_series_term_45 1 = 0 := by
  simp [compute_power_series_term_45]

#guard compute_power_series_term_45 0 == 0
#guard compute_power_series_term_45 1 == 0
#eval compute_power_series_term_45 1
