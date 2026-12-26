/-! # Fourier harmonic component (order 43)
Formal Lean 4 properties for `compute_fourier_comp_term_43` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 43) / 43`. -/
def compute_fourier_comp_term_43 (x : Nat) : Nat :=
  (x ^ 43) / 43

/-- At zero, `compute_fourier_comp_term_43 0` evaluates to `0` since `0 ^ 43 = 0`. -/
theorem compute_fourier_comp_term_43_zero : compute_fourier_comp_term_43 0 = 0 := by
  simp [compute_fourier_comp_term_43]

/-- The term is bounded above by the numerator `x ^ 43`. -/
theorem compute_fourier_comp_term_43_le_pow (x : Nat) : compute_fourier_comp_term_43 x ≤ x ^ 43 := by
  exact Nat.div_le_self (x ^ 43) 43

/-- `compute_fourier_comp_term_43` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_43_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_43 x ≤ compute_fourier_comp_term_43 y := by
  dsimp [compute_fourier_comp_term_43]
  have h1 : x ^ 43 / 43 * 43 ≤ x ^ 43 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 43) 43
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 43)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 43))

/-- Multiplying back by `43` never exceeds `x ^ 43`. -/
theorem compute_fourier_comp_term_43_mul_le (x : Nat) : 43 * compute_fourier_comp_term_43 x ≤ x ^ 43 := by
  exact Nat.mul_div_le (x ^ 43) 43

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_43 x` and remainder. -/
theorem compute_fourier_comp_term_43_div_add_mod (x : Nat) :
    43 * compute_fourier_comp_term_43 x + x ^ 43 % 43 = x ^ 43 := by
  exact Nat.div_add_mod (x ^ 43) 43

/-- Evaluation at `1` equals `1 / 43`. -/
theorem compute_fourier_comp_term_43_one : compute_fourier_comp_term_43 1 = 0 := by
  simp [compute_fourier_comp_term_43]

#guard compute_fourier_comp_term_43 0 == 0
#guard compute_fourier_comp_term_43 1 == 0
#eval compute_fourier_comp_term_43 1
