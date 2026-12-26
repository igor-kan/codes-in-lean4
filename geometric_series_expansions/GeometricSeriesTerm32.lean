/-! # geometric series term (order 32)
Formal Lean 4 properties for `compute_geometric_series_term_32` in series summation.
-/

/-- Evaluates the integer-scaled geometric series term term `(x ^ 32) / 32`. -/
def compute_geometric_series_term_32 (x : Nat) : Nat :=
  (x ^ 32) / 32

/-- At zero, `compute_geometric_series_term_32 0` evaluates to `0` since `0 ^ 32 = 0`. -/
theorem compute_geometric_series_term_32_zero : compute_geometric_series_term_32 0 = 0 := by
  simp [compute_geometric_series_term_32]

/-- The term is bounded above by the numerator `x ^ 32`. -/
theorem compute_geometric_series_term_32_le_pow (x : Nat) : compute_geometric_series_term_32 x ≤ x ^ 32 := by
  exact Nat.div_le_self (x ^ 32) 32

/-- `compute_geometric_series_term_32` is monotone non-decreasing on `Nat`. -/
theorem compute_geometric_series_term_32_mono {x y : Nat} (h : x ≤ y) : compute_geometric_series_term_32 x ≤ compute_geometric_series_term_32 y := by
  dsimp [compute_geometric_series_term_32]
  have h1 : x ^ 32 / 32 * 32 ≤ x ^ 32 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 32) 32
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 32)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 32))

/-- Multiplying back by `32` never exceeds `x ^ 32`. -/
theorem compute_geometric_series_term_32_mul_le (x : Nat) : 32 * compute_geometric_series_term_32 x ≤ x ^ 32 := by
  exact Nat.mul_div_le (x ^ 32) 32

/-- Euclidean division identity linking quotient `compute_geometric_series_term_32 x` and remainder. -/
theorem compute_geometric_series_term_32_div_add_mod (x : Nat) :
    32 * compute_geometric_series_term_32 x + x ^ 32 % 32 = x ^ 32 := by
  exact Nat.div_add_mod (x ^ 32) 32

/-- Evaluation at `1` equals `1 / 32`. -/
theorem compute_geometric_series_term_32_one : compute_geometric_series_term_32 1 = 0 := by
  simp [compute_geometric_series_term_32]

#guard compute_geometric_series_term_32 0 == 0
#guard compute_geometric_series_term_32 1 == 0
#eval compute_geometric_series_term_32 1
