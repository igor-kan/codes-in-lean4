/-! # geometric series term (order 22)
Formal Lean 4 properties for `compute_geometric_series_term_22` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 22) / 22`. -/
def compute_geometric_series_term_22 (x : Nat) : Nat :=
  (x ^ 22) / 22

/-- At zero, `compute_geometric_series_term_22 0` evaluates to `0` since `0 ^ 22 = 0`. -/
theorem compute_geometric_series_term_22_zero : compute_geometric_series_term_22 0 = 0 := by
  simp [compute_geometric_series_term_22]

/-- The term is bounded above by the numerator `x ^ 22`. -/
theorem compute_geometric_series_term_22_le_pow (x : Nat) : compute_geometric_series_term_22 x ≤ x ^ 22 := by
  exact Nat.div_le_self (x ^ 22) 22

/-- `compute_geometric_series_term_22` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_22_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_22 x ≤ compute_geometric_series_term_22 y := by
  dsimp [compute_geometric_series_term_22]
  have h1 : x ^ 22 / 22 * 22 ≤ x ^ 22 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 22) 22
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 22)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 22))

/-- Multiplying back by `22` never exceeds `x ^ 22`. -/
theorem compute_geometric_series_term_22_mul_le (x : Nat) : 22 * compute_geometric_series_term_22 x ≤ x ^ 22 := by
  exact Nat.mul_div_le (x ^ 22) 22

/-- Euclidean division identity linking quotient `compute_geometric_series_term_22 x` and remainder. -/
theorem compute_geometric_series_term_22_div_add_mod (x : Nat) :
    22 * compute_geometric_series_term_22 x + x ^ 22 % 22 = x ^ 22 := by
  exact Nat.div_add_mod (x ^ 22) 22

/-- Evaluation at `1` equals `1 / 22`. -/
theorem compute_geometric_series_term_22_one : compute_geometric_series_term_22 1 = 0 := by
  simp [compute_geometric_series_term_22]

#guard compute_geometric_series_term_22 0 == 0
#guard compute_geometric_series_term_22 1 == 0
#eval compute_geometric_series_term_22 1
