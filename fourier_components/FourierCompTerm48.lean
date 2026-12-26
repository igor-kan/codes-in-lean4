/-! # Fourier harmonic component (order 48)
Formal Lean 4 properties for `compute_fourier_comp_term_48` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 48) / 48`. -/
def compute_fourier_comp_term_48 (x : Nat) : Nat :=
  (x ^ 48) / 48

/-- At zero, `compute_fourier_comp_term_48 0` evaluates to `0` since `0 ^ 48 = 0`. -/
theorem compute_fourier_comp_term_48_zero : compute_fourier_comp_term_48 0 = 0 := by
  simp [compute_fourier_comp_term_48]

/-- The term is bounded above by the numerator `x ^ 48`. -/
theorem compute_fourier_comp_term_48_le_pow (x : Nat) : compute_fourier_comp_term_48 x ≤ x ^ 48 := by
  exact Nat.div_le_self (x ^ 48) 48

/-- `compute_fourier_comp_term_48` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_48_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_48 x ≤ compute_fourier_comp_term_48 y := by
  dsimp [compute_fourier_comp_term_48]
  have h1 : x ^ 48 / 48 * 48 ≤ x ^ 48 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 48) 48
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 48)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 48))

/-- Multiplying back by `48` never exceeds `x ^ 48`. -/
theorem compute_fourier_comp_term_48_mul_le (x : Nat) : 48 * compute_fourier_comp_term_48 x ≤ x ^ 48 := by
  exact Nat.mul_div_le (x ^ 48) 48

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_48 x` and remainder. -/
theorem compute_fourier_comp_term_48_div_add_mod (x : Nat) :
    48 * compute_fourier_comp_term_48 x + x ^ 48 % 48 = x ^ 48 := by
  exact Nat.div_add_mod (x ^ 48) 48

/-- Evaluation at `1` equals `1 / 48`. -/
theorem compute_fourier_comp_term_48_one : compute_fourier_comp_term_48 1 = 0 := by
  simp [compute_fourier_comp_term_48]

#guard compute_fourier_comp_term_48 0 == 0
#guard compute_fourier_comp_term_48 1 == 0
#eval compute_fourier_comp_term_48 1
