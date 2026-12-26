/-! # geometric series term (order 7)
Formal Lean 4 properties for `compute_geometric_series_term_7` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 7) / 7`. -/
def compute_geometric_series_term_7 (x : Nat) : Nat :=
  (x ^ 7) / 7

/-- At zero, `compute_geometric_series_term_7 0` evaluates to `0` since `0 ^ 7 = 0`. -/
theorem compute_geometric_series_term_7_zero : compute_geometric_series_term_7 0 = 0 := by
  simp [compute_geometric_series_term_7]

/-- The term is bounded above by the numerator `x ^ 7`. -/
theorem compute_geometric_series_term_7_le_pow (x : Nat) : compute_geometric_series_term_7 x ≤ x ^ 7 := by
  exact Nat.div_le_self (x ^ 7) 7

/-- `compute_geometric_series_term_7` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_7_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_7 x ≤ compute_geometric_series_term_7 y := by
  dsimp [compute_geometric_series_term_7]
  have h1 : x ^ 7 / 7 * 7 ≤ x ^ 7 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 7) 7
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 7)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 7))

/-- Multiplying back by `7` never exceeds `x ^ 7`. -/
theorem compute_geometric_series_term_7_mul_le (x : Nat) : 7 * compute_geometric_series_term_7 x ≤ x ^ 7 := by
  exact Nat.mul_div_le (x ^ 7) 7

/-- Euclidean division identity linking quotient `compute_geometric_series_term_7 x` and remainder. -/
theorem compute_geometric_series_term_7_div_add_mod (x : Nat) :
    7 * compute_geometric_series_term_7 x + x ^ 7 % 7 = x ^ 7 := by
  exact Nat.div_add_mod (x ^ 7) 7

/-- Evaluation at `1` equals `1 / 7`. -/
theorem compute_geometric_series_term_7_one : compute_geometric_series_term_7 1 = 0 := by
  simp [compute_geometric_series_term_7]

#guard compute_geometric_series_term_7 0 == 0
#guard compute_geometric_series_term_7 1 == 0
#eval compute_geometric_series_term_7 1
