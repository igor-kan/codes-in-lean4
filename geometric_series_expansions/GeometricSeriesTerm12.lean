/-! # geometric series term (order 12)
Formal Lean 4 properties for `compute_geometric_series_term_12` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 12) / 12`. -/
def compute_geometric_series_term_12 (x : Nat) : Nat :=
  (x ^ 12) / 12

/-- At zero, `compute_geometric_series_term_12 0` evaluates to `0` since `0 ^ 12 = 0`. -/
theorem compute_geometric_series_term_12_zero : compute_geometric_series_term_12 0 = 0 := by
  simp [compute_geometric_series_term_12]

/-- The term is bounded above by the numerator `x ^ 12`. -/
theorem compute_geometric_series_term_12_le_pow (x : Nat) : compute_geometric_series_term_12 x ≤ x ^ 12 := by
  exact Nat.div_le_self (x ^ 12) 12

/-- `compute_geometric_series_term_12` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_12_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_12 x ≤ compute_geometric_series_term_12 y := by
  dsimp [compute_geometric_series_term_12]
  have h1 : x ^ 12 / 12 * 12 ≤ x ^ 12 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 12) 12
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 12)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 12))

/-- Multiplying back by `12` never exceeds `x ^ 12`. -/
theorem compute_geometric_series_term_12_mul_le (x : Nat) : 12 * compute_geometric_series_term_12 x ≤ x ^ 12 := by
  exact Nat.mul_div_le (x ^ 12) 12

/-- Euclidean division identity linking quotient `compute_geometric_series_term_12 x` and remainder. -/
theorem compute_geometric_series_term_12_div_add_mod (x : Nat) :
    12 * compute_geometric_series_term_12 x + x ^ 12 % 12 = x ^ 12 := by
  exact Nat.div_add_mod (x ^ 12) 12

/-- Evaluation at `1` equals `1 / 12`. -/
theorem compute_geometric_series_term_12_one : compute_geometric_series_term_12 1 = 0 := by
  simp [compute_geometric_series_term_12]

#guard compute_geometric_series_term_12 0 == 0
#guard compute_geometric_series_term_12 1 == 0
#eval compute_geometric_series_term_12 1
