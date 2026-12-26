/-! # Fourier harmonic component (order 18)
Formal Lean 4 properties for `compute_fourier_comp_term_18` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 18) / 18`. -/
def compute_fourier_comp_term_18 (x : Nat) : Nat :=
  (x ^ 18) / 18

/-- At zero, `compute_fourier_comp_term_18 0` evaluates to `0` since `0 ^ 18 = 0`. -/
theorem compute_fourier_comp_term_18_zero : compute_fourier_comp_term_18 0 = 0 := by
  simp [compute_fourier_comp_term_18]

/-- The term is bounded above by the numerator `x ^ 18`. -/
theorem compute_fourier_comp_term_18_le_pow (x : Nat) : compute_fourier_comp_term_18 x ≤ x ^ 18 := by
  exact Nat.div_le_self (x ^ 18) 18

/-- `compute_fourier_comp_term_18` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_18_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_18 x ≤ compute_fourier_comp_term_18 y := by
  dsimp [compute_fourier_comp_term_18]
  have h1 : x ^ 18 / 18 * 18 ≤ x ^ 18 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 18) 18
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 18)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 18))

/-- Multiplying back by `18` never exceeds `x ^ 18`. -/
theorem compute_fourier_comp_term_18_mul_le (x : Nat) : 18 * compute_fourier_comp_term_18 x ≤ x ^ 18 := by
  exact Nat.mul_div_le (x ^ 18) 18

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_18 x` and remainder. -/
theorem compute_fourier_comp_term_18_div_add_mod (x : Nat) :
    18 * compute_fourier_comp_term_18 x + x ^ 18 % 18 = x ^ 18 := by
  exact Nat.div_add_mod (x ^ 18) 18

/-- Evaluation at `1` equals `1 / 18`. -/
theorem compute_fourier_comp_term_18_one : compute_fourier_comp_term_18 1 = 0 := by
  simp [compute_fourier_comp_term_18]

#guard compute_fourier_comp_term_18 0 == 0
#guard compute_fourier_comp_term_18 1 == 0
#eval compute_fourier_comp_term_18 1
