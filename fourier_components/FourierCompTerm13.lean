/-! # Fourier harmonic component (order 13)
Formal Lean 4 properties for `compute_fourier_comp_term_13` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 13) / 13`. -/
def compute_fourier_comp_term_13 (x : Nat) : Nat :=
  (x ^ 13) / 13

/-- At zero, `compute_fourier_comp_term_13 0` evaluates to `0` since `0 ^ 13 = 0`. -/
theorem compute_fourier_comp_term_13_zero : compute_fourier_comp_term_13 0 = 0 := by
  simp [compute_fourier_comp_term_13]

/-- The term is bounded above by the numerator `x ^ 13`. -/
theorem compute_fourier_comp_term_13_le_pow (x : Nat) : compute_fourier_comp_term_13 x ≤ x ^ 13 := by
  exact Nat.div_le_self (x ^ 13) 13

/-- `compute_fourier_comp_term_13` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_13_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_13 x ≤ compute_fourier_comp_term_13 y := by
  dsimp [compute_fourier_comp_term_13]
  have h1 : x ^ 13 / 13 * 13 ≤ x ^ 13 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 13) 13
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 13)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 13))

/-- Multiplying back by `13` never exceeds `x ^ 13`. -/
theorem compute_fourier_comp_term_13_mul_le (x : Nat) : 13 * compute_fourier_comp_term_13 x ≤ x ^ 13 := by
  exact Nat.mul_div_le (x ^ 13) 13

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_13 x` and remainder. -/
theorem compute_fourier_comp_term_13_div_add_mod (x : Nat) :
    13 * compute_fourier_comp_term_13 x + x ^ 13 % 13 = x ^ 13 := by
  exact Nat.div_add_mod (x ^ 13) 13

/-- Evaluation at `1` equals `1 / 13`. -/
theorem compute_fourier_comp_term_13_one : compute_fourier_comp_term_13 1 = 0 := by
  simp [compute_fourier_comp_term_13]

#guard compute_fourier_comp_term_13 0 == 0
#guard compute_fourier_comp_term_13 1 == 0
#eval compute_fourier_comp_term_13 1
