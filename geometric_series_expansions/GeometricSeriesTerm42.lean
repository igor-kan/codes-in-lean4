/-! # geometric series term (order 42)
Formal Lean 4 properties for `compute_geometric_series_term_42` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 42) / 42`. -/
def compute_geometric_series_term_42 (x : Nat) : Nat :=
  (x ^ 42) / 42

/-- At zero, `compute_geometric_series_term_42 0` evaluates to `0` since `0 ^ 42 = 0`. -/
theorem compute_geometric_series_term_42_zero : compute_geometric_series_term_42 0 = 0 := by
  simp [compute_geometric_series_term_42]

/-- The term is bounded above by the numerator `x ^ 42`. -/
theorem compute_geometric_series_term_42_le_pow (x : Nat) : compute_geometric_series_term_42 x ≤ x ^ 42 := by
  exact Nat.div_le_self (x ^ 42) 42

/-- `compute_geometric_series_term_42` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_42_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_42 x ≤ compute_geometric_series_term_42 y := by
  dsimp [compute_geometric_series_term_42]
  have h1 : x ^ 42 / 42 * 42 ≤ x ^ 42 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 42) 42
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 42)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 42))

/-- Multiplying back by `42` never exceeds `x ^ 42`. -/
theorem compute_geometric_series_term_42_mul_le (x : Nat) : 42 * compute_geometric_series_term_42 x ≤ x ^ 42 := by
  exact Nat.mul_div_le (x ^ 42) 42

/-- Euclidean division identity linking quotient `compute_geometric_series_term_42 x` and remainder. -/
theorem compute_geometric_series_term_42_div_add_mod (x : Nat) :
    42 * compute_geometric_series_term_42 x + x ^ 42 % 42 = x ^ 42 := by
  exact Nat.div_add_mod (x ^ 42) 42

/-- Evaluation at `1` equals `1 / 42`. -/
theorem compute_geometric_series_term_42_one : compute_geometric_series_term_42 1 = 0 := by
  simp [compute_geometric_series_term_42]

#guard compute_geometric_series_term_42 0 == 0
#guard compute_geometric_series_term_42 1 == 0
#eval compute_geometric_series_term_42 1
