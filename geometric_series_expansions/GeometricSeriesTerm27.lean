/-! # geometric series term (order 27)
Formal Lean 4 properties for `compute_geometric_series_term_27` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 27) / 27`. -/
def compute_geometric_series_term_27 (x : Nat) : Nat :=
  (x ^ 27) / 27

/-- At zero, `compute_geometric_series_term_27 0` evaluates to `0` since `0 ^ 27 = 0`. -/
theorem compute_geometric_series_term_27_zero : compute_geometric_series_term_27 0 = 0 := by
  simp [compute_geometric_series_term_27]

/-- The term is bounded above by the numerator `x ^ 27`. -/
theorem compute_geometric_series_term_27_le_pow (x : Nat) : compute_geometric_series_term_27 x ≤ x ^ 27 := by
  exact Nat.div_le_self (x ^ 27) 27

/-- `compute_geometric_series_term_27` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_27_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_27 x ≤ compute_geometric_series_term_27 y := by
  dsimp [compute_geometric_series_term_27]
  have h1 : x ^ 27 / 27 * 27 ≤ x ^ 27 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 27) 27
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 27)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 27))

/-- Multiplying back by `27` never exceeds `x ^ 27`. -/
theorem compute_geometric_series_term_27_mul_le (x : Nat) : 27 * compute_geometric_series_term_27 x ≤ x ^ 27 := by
  exact Nat.mul_div_le (x ^ 27) 27

/-- Euclidean division identity linking quotient `compute_geometric_series_term_27 x` and remainder. -/
theorem compute_geometric_series_term_27_div_add_mod (x : Nat) :
    27 * compute_geometric_series_term_27 x + x ^ 27 % 27 = x ^ 27 := by
  exact Nat.div_add_mod (x ^ 27) 27

/-- Evaluation at `1` equals `1 / 27`. -/
theorem compute_geometric_series_term_27_one : compute_geometric_series_term_27 1 = 0 := by
  simp [compute_geometric_series_term_27]

#guard compute_geometric_series_term_27 0 == 0
#guard compute_geometric_series_term_27 1 == 0
#eval compute_geometric_series_term_27 1
