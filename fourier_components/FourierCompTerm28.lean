/-! # Fourier harmonic component (order 28)
Formal Lean 4 properties for `compute_fourier_comp_term_28` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 28) / 28`. -/
def compute_fourier_comp_term_28 (x : Nat) : Nat :=
  (x ^ 28) / 28

/-- At zero, `compute_fourier_comp_term_28 0` evaluates to `0` since `0 ^ 28 = 0`. -/
theorem compute_fourier_comp_term_28_zero : compute_fourier_comp_term_28 0 = 0 := by
  simp [compute_fourier_comp_term_28]

/-- The term is bounded above by the numerator `x ^ 28`. -/
theorem compute_fourier_comp_term_28_le_pow (x : Nat) : compute_fourier_comp_term_28 x ≤ x ^ 28 := by
  exact Nat.div_le_self (x ^ 28) 28

/-- `compute_fourier_comp_term_28` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_28_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_28 x ≤ compute_fourier_comp_term_28 y := by
  dsimp [compute_fourier_comp_term_28]
  have h1 : x ^ 28 / 28 * 28 ≤ x ^ 28 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 28) 28
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 28)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 28))

/-- Multiplying back by `28` never exceeds `x ^ 28`. -/
theorem compute_fourier_comp_term_28_mul_le (x : Nat) : 28 * compute_fourier_comp_term_28 x ≤ x ^ 28 := by
  exact Nat.mul_div_le (x ^ 28) 28

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_28 x` and remainder. -/
theorem compute_fourier_comp_term_28_div_add_mod (x : Nat) :
    28 * compute_fourier_comp_term_28 x + x ^ 28 % 28 = x ^ 28 := by
  exact Nat.div_add_mod (x ^ 28) 28

/-- Evaluation at `1` equals `1 / 28`. -/
theorem compute_fourier_comp_term_28_one : compute_fourier_comp_term_28 1 = 0 := by
  simp [compute_fourier_comp_term_28]

#guard compute_fourier_comp_term_28 0 == 0
#guard compute_fourier_comp_term_28 1 == 0
#eval compute_fourier_comp_term_28 1
