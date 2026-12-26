/-! # Fourier harmonic component (order 3)
Formal Lean 4 properties for `compute_fourier_comp_term_3` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 3) / 3`. -/
def compute_fourier_comp_term_3 (x : Nat) : Nat :=
  (x ^ 3) / 3

/-- At zero, `compute_fourier_comp_term_3 0` evaluates to `0` since `0 ^ 3 = 0`. -/
theorem compute_fourier_comp_term_3_zero : compute_fourier_comp_term_3 0 = 0 := by
  simp [compute_fourier_comp_term_3]

/-- The term is bounded above by the numerator `x ^ 3`. -/
theorem compute_fourier_comp_term_3_le_pow (x : Nat) : compute_fourier_comp_term_3 x ≤ x ^ 3 := by
  exact Nat.div_le_self (x ^ 3) 3

/-- `compute_fourier_comp_term_3` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_3_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_3 x ≤ compute_fourier_comp_term_3 y := by
  dsimp [compute_fourier_comp_term_3]
  have h1 : x ^ 3 / 3 * 3 ≤ x ^ 3 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 3) 3
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 3)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 3))

/-- Multiplying back by `3` never exceeds `x ^ 3`. -/
theorem compute_fourier_comp_term_3_mul_le (x : Nat) : 3 * compute_fourier_comp_term_3 x ≤ x ^ 3 := by
  exact Nat.mul_div_le (x ^ 3) 3

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_3 x` and remainder. -/
theorem compute_fourier_comp_term_3_div_add_mod (x : Nat) :
    3 * compute_fourier_comp_term_3 x + x ^ 3 % 3 = x ^ 3 := by
  exact Nat.div_add_mod (x ^ 3) 3

/-- Evaluation at `1` equals `1 / 3`. -/
theorem compute_fourier_comp_term_3_one : compute_fourier_comp_term_3 1 = 0 := by
  simp [compute_fourier_comp_term_3]

#guard compute_fourier_comp_term_3 0 == 0
#guard compute_fourier_comp_term_3 1 == 0
#eval compute_fourier_comp_term_3 1
