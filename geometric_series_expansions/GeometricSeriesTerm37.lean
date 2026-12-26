/-! # geometric series term (order 37)
Formal Lean 4 properties for `compute_geometric_series_term_37` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 37) / 37`. -/
def compute_geometric_series_term_37 (x : Nat) : Nat :=
  (x ^ 37) / 37

/-- At zero, `compute_geometric_series_term_37 0` evaluates to `0` since `0 ^ 37 = 0`. -/
theorem compute_geometric_series_term_37_zero : compute_geometric_series_term_37 0 = 0 := by
  simp [compute_geometric_series_term_37]

/-- The term is bounded above by the numerator `x ^ 37`. -/
theorem compute_geometric_series_term_37_le_pow (x : Nat) : compute_geometric_series_term_37 x ≤ x ^ 37 := by
  exact Nat.div_le_self (x ^ 37) 37

/-- `compute_geometric_series_term_37` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_37_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_37 x ≤ compute_geometric_series_term_37 y := by
  dsimp [compute_geometric_series_term_37]
  have h1 : x ^ 37 / 37 * 37 ≤ x ^ 37 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 37) 37
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 37)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 37))

/-- Multiplying back by `37` never exceeds `x ^ 37`. -/
theorem compute_geometric_series_term_37_mul_le (x : Nat) : 37 * compute_geometric_series_term_37 x ≤ x ^ 37 := by
  exact Nat.mul_div_le (x ^ 37) 37

/-- Euclidean division identity linking quotient `compute_geometric_series_term_37 x` and remainder. -/
theorem compute_geometric_series_term_37_div_add_mod (x : Nat) :
    37 * compute_geometric_series_term_37 x + x ^ 37 % 37 = x ^ 37 := by
  exact Nat.div_add_mod (x ^ 37) 37

/-- Evaluation at `1` equals `1 / 37`. -/
theorem compute_geometric_series_term_37_one : compute_geometric_series_term_37 1 = 0 := by
  simp [compute_geometric_series_term_37]

#guard compute_geometric_series_term_37 0 == 0
#guard compute_geometric_series_term_37 1 == 0
#eval compute_geometric_series_term_37 1
