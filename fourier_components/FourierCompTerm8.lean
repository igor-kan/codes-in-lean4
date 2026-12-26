/-! # Fourier harmonic component (order 8)
Formal Lean 4 properties for `compute_fourier_comp_term_8` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 8) / 8`. -/
def compute_fourier_comp_term_8 (x : Nat) : Nat :=
  (x ^ 8) / 8

/-- At zero, `compute_fourier_comp_term_8 0` evaluates to `0` since `0 ^ 8 = 0`. -/
theorem compute_fourier_comp_term_8_zero : compute_fourier_comp_term_8 0 = 0 := by
  simp [compute_fourier_comp_term_8]

/-- The term is bounded above by the numerator `x ^ 8`. -/
theorem compute_fourier_comp_term_8_le_pow (x : Nat) : compute_fourier_comp_term_8 x ≤ x ^ 8 := by
  exact Nat.div_le_self (x ^ 8) 8

/-- `compute_fourier_comp_term_8` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_8_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_8 x ≤ compute_fourier_comp_term_8 y := by
  dsimp [compute_fourier_comp_term_8]
  have h1 : x ^ 8 / 8 * 8 ≤ x ^ 8 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 8) 8
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 8)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 8))

/-- Multiplying back by `8` never exceeds `x ^ 8`. -/
theorem compute_fourier_comp_term_8_mul_le (x : Nat) : 8 * compute_fourier_comp_term_8 x ≤ x ^ 8 := by
  exact Nat.mul_div_le (x ^ 8) 8

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_8 x` and remainder. -/
theorem compute_fourier_comp_term_8_div_add_mod (x : Nat) :
    8 * compute_fourier_comp_term_8 x + x ^ 8 % 8 = x ^ 8 := by
  exact Nat.div_add_mod (x ^ 8) 8

/-- Evaluation at `1` equals `1 / 8`. -/
theorem compute_fourier_comp_term_8_one : compute_fourier_comp_term_8 1 = 0 := by
  simp [compute_fourier_comp_term_8]

#guard compute_fourier_comp_term_8 0 == 0
#guard compute_fourier_comp_term_8 1 == 0
#eval compute_fourier_comp_term_8 1
