/-! # Fourier harmonic component (order 33)
Formal Lean 4 properties for `compute_fourier_comp_term_33` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 33) / 33`. -/
def compute_fourier_comp_term_33 (x : Nat) : Nat :=
  (x ^ 33) / 33

/-- At zero, `compute_fourier_comp_term_33 0` evaluates to `0` since `0 ^ 33 = 0`. -/
theorem compute_fourier_comp_term_33_zero : compute_fourier_comp_term_33 0 = 0 := by
  simp [compute_fourier_comp_term_33]

/-- The term is bounded above by the numerator `x ^ 33`. -/
theorem compute_fourier_comp_term_33_le_pow (x : Nat) : compute_fourier_comp_term_33 x ≤ x ^ 33 := by
  exact Nat.div_le_self (x ^ 33) 33

/-- `compute_fourier_comp_term_33` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_33_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_33 x ≤ compute_fourier_comp_term_33 y := by
  dsimp [compute_fourier_comp_term_33]
  have h1 : x ^ 33 / 33 * 33 ≤ x ^ 33 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 33) 33
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 33)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 33))

/-- Multiplying back by `33` never exceeds `x ^ 33`. -/
theorem compute_fourier_comp_term_33_mul_le (x : Nat) : 33 * compute_fourier_comp_term_33 x ≤ x ^ 33 := by
  exact Nat.mul_div_le (x ^ 33) 33

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_33 x` and remainder. -/
theorem compute_fourier_comp_term_33_div_add_mod (x : Nat) :
    33 * compute_fourier_comp_term_33 x + x ^ 33 % 33 = x ^ 33 := by
  exact Nat.div_add_mod (x ^ 33) 33

/-- Evaluation at `1` equals `1 / 33`. -/
theorem compute_fourier_comp_term_33_one : compute_fourier_comp_term_33 1 = 0 := by
  simp [compute_fourier_comp_term_33]

#guard compute_fourier_comp_term_33 0 == 0
#guard compute_fourier_comp_term_33 1 == 0
#eval compute_fourier_comp_term_33 1
