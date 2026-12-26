/-! # geometric series term (order 47)
Formal Lean 4 properties for `compute_geometric_series_term_47` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 47) / 47`. -/
def compute_geometric_series_term_47 (x : Nat) : Nat :=
  (x ^ 47) / 47

/-- At zero, `compute_geometric_series_term_47 0` evaluates to `0` since `0 ^ 47 = 0`. -/
theorem compute_geometric_series_term_47_zero : compute_geometric_series_term_47 0 = 0 := by
  simp [compute_geometric_series_term_47]

/-- The term is bounded above by the numerator `x ^ 47`. -/
theorem compute_geometric_series_term_47_le_pow (x : Nat) : compute_geometric_series_term_47 x ≤ x ^ 47 := by
  exact Nat.div_le_self (x ^ 47) 47

/-- `compute_geometric_series_term_47` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_47_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_47 x ≤ compute_geometric_series_term_47 y := by
  dsimp [compute_geometric_series_term_47]
  have h1 : x ^ 47 / 47 * 47 ≤ x ^ 47 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 47) 47
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 47)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 47))

/-- Multiplying back by `47` never exceeds `x ^ 47`. -/
theorem compute_geometric_series_term_47_mul_le (x : Nat) : 47 * compute_geometric_series_term_47 x ≤ x ^ 47 := by
  exact Nat.mul_div_le (x ^ 47) 47

/-- Euclidean division identity linking quotient `compute_geometric_series_term_47 x` and remainder. -/
theorem compute_geometric_series_term_47_div_add_mod (x : Nat) :
    47 * compute_geometric_series_term_47 x + x ^ 47 % 47 = x ^ 47 := by
  exact Nat.div_add_mod (x ^ 47) 47

/-- Evaluation at `1` equals `1 / 47`. -/
theorem compute_geometric_series_term_47_one : compute_geometric_series_term_47 1 = 0 := by
  simp [compute_geometric_series_term_47]

#guard compute_geometric_series_term_47 0 == 0
#guard compute_geometric_series_term_47 1 == 0
#eval compute_geometric_series_term_47 1
