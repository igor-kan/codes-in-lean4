/-! # geometric series term (order 17)
Formal Lean 4 properties for `compute_geometric_series_term_17` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 17) / 17`. -/
def compute_geometric_series_term_17 (x : Nat) : Nat :=
  (x ^ 17) / 17

/-- At zero, `compute_geometric_series_term_17 0` evaluates to `0` since `0 ^ 17 = 0`. -/
theorem compute_geometric_series_term_17_zero : compute_geometric_series_term_17 0 = 0 := by
  simp [compute_geometric_series_term_17]

/-- The term is bounded above by the numerator `x ^ 17`. -/
theorem compute_geometric_series_term_17_le_pow (x : Nat) : compute_geometric_series_term_17 x ≤ x ^ 17 := by
  exact Nat.div_le_self (x ^ 17) 17

/-- `compute_geometric_series_term_17` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_17_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_17 x ≤ compute_geometric_series_term_17 y := by
  dsimp [compute_geometric_series_term_17]
  have h1 : x ^ 17 / 17 * 17 ≤ x ^ 17 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 17) 17
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 17)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 17))

/-- Multiplying back by `17` never exceeds `x ^ 17`. -/
theorem compute_geometric_series_term_17_mul_le (x : Nat) : 17 * compute_geometric_series_term_17 x ≤ x ^ 17 := by
  exact Nat.mul_div_le (x ^ 17) 17

/-- Euclidean division identity linking quotient `compute_geometric_series_term_17 x` and remainder. -/
theorem compute_geometric_series_term_17_div_add_mod (x : Nat) :
    17 * compute_geometric_series_term_17 x + x ^ 17 % 17 = x ^ 17 := by
  exact Nat.div_add_mod (x ^ 17) 17

/-- Evaluation at `1` equals `1 / 17`. -/
theorem compute_geometric_series_term_17_one : compute_geometric_series_term_17 1 = 0 := by
  simp [compute_geometric_series_term_17]

#guard compute_geometric_series_term_17 0 == 0
#guard compute_geometric_series_term_17 1 == 0
#eval compute_geometric_series_term_17 1
