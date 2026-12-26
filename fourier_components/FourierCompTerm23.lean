/-! # Fourier harmonic component (order 23)
Formal Lean 4 properties for `compute_fourier_comp_term_23` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 23) / 23`. -/
def compute_fourier_comp_term_23 (x : Nat) : Nat :=
  (x ^ 23) / 23

/-- At zero, `compute_fourier_comp_term_23 0` evaluates to `0` since `0 ^ 23 = 0`. -/
theorem compute_fourier_comp_term_23_zero : compute_fourier_comp_term_23 0 = 0 := by
  simp [compute_fourier_comp_term_23]

/-- The term is bounded above by the numerator `x ^ 23`. -/
theorem compute_fourier_comp_term_23_le_pow (x : Nat) : compute_fourier_comp_term_23 x ≤ x ^ 23 := by
  exact Nat.div_le_self (x ^ 23) 23

/-- `compute_fourier_comp_term_23` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_23_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_23 x ≤ compute_fourier_comp_term_23 y := by
  dsimp [compute_fourier_comp_term_23]
  have h1 : x ^ 23 / 23 * 23 ≤ x ^ 23 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 23) 23
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 23)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 23))

/-- Multiplying back by `23` never exceeds `x ^ 23`. -/
theorem compute_fourier_comp_term_23_mul_le (x : Nat) : 23 * compute_fourier_comp_term_23 x ≤ x ^ 23 := by
  exact Nat.mul_div_le (x ^ 23) 23

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_23 x` and remainder. -/
theorem compute_fourier_comp_term_23_div_add_mod (x : Nat) :
    23 * compute_fourier_comp_term_23 x + x ^ 23 % 23 = x ^ 23 := by
  exact Nat.div_add_mod (x ^ 23) 23

/-- Evaluation at `1` equals `1 / 23`. -/
theorem compute_fourier_comp_term_23_one : compute_fourier_comp_term_23 1 = 0 := by
  simp [compute_fourier_comp_term_23]

#guard compute_fourier_comp_term_23 0 == 0
#guard compute_fourier_comp_term_23 1 == 0
#eval compute_fourier_comp_term_23 1
