/-! # geometric series term (order 2)
Formal Lean 4 properties for `compute_geometric_series_term_2` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 2) / 2`. -/
def compute_geometric_series_term_2 (x : Nat) : Nat :=
  (x ^ 2) / 2

/-- At zero, `compute_geometric_series_term_2 0` evaluates to `0` since `0 ^ 2 = 0`. -/
theorem compute_geometric_series_term_2_zero : compute_geometric_series_term_2 0 = 0 := by
  simp [compute_geometric_series_term_2]

/-- The term is bounded above by the numerator `x ^ 2`. -/
theorem compute_geometric_series_term_2_le_pow (x : Nat) : compute_geometric_series_term_2 x ≤ x ^ 2 := by
  exact Nat.div_le_self (x ^ 2) 2

/-- `compute_geometric_series_term_2` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_2_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_2 x ≤ compute_geometric_series_term_2 y := by
  dsimp [compute_geometric_series_term_2]
  have h1 : x ^ 2 / 2 * 2 ≤ x ^ 2 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 2) 2
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 2)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 2))

/-- Multiplying back by `2` never exceeds `x ^ 2`. -/
theorem compute_geometric_series_term_2_mul_le (x : Nat) : 2 * compute_geometric_series_term_2 x ≤ x ^ 2 := by
  exact Nat.mul_div_le (x ^ 2) 2

/-- Euclidean division identity linking quotient `compute_geometric_series_term_2 x` and remainder. -/
theorem compute_geometric_series_term_2_div_add_mod (x : Nat) :
    2 * compute_geometric_series_term_2 x + x ^ 2 % 2 = x ^ 2 := by
  exact Nat.div_add_mod (x ^ 2) 2

/-- Evaluation at `1` equals `1 / 2`. -/
theorem compute_geometric_series_term_2_one : compute_geometric_series_term_2 1 = 0 := by
  simp [compute_geometric_series_term_2]

#guard compute_geometric_series_term_2 0 == 0
#guard compute_geometric_series_term_2 1 == 0
#eval compute_geometric_series_term_2 1
