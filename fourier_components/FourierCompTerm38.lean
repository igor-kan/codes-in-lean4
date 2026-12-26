/-! # Fourier harmonic component (order 38)
Formal Lean 4 properties for `compute_fourier_comp_term_38` in spectral analysis.
-/

/-- Evaluates the integer-scaled Fourier harmonic component term `(x ^ 38) / 38`. -/
def compute_fourier_comp_term_38 (x : Nat) : Nat :=
  (x ^ 38) / 38

/-- At zero, `compute_fourier_comp_term_38 0` evaluates to `0` since `0 ^ 38 = 0`. -/
theorem compute_fourier_comp_term_38_zero : compute_fourier_comp_term_38 0 = 0 := by
  simp [compute_fourier_comp_term_38]

/-- The term is bounded above by the numerator `x ^ 38`. -/
theorem compute_fourier_comp_term_38_le_pow (x : Nat) : compute_fourier_comp_term_38 x ≤ x ^ 38 := by
  exact Nat.div_le_self (x ^ 38) 38

/-- `compute_fourier_comp_term_38` is monotone non-decreasing on `Nat`. -/
theorem compute_fourier_comp_term_38_mono {x y : Nat} (h : x ≤ y) : compute_fourier_comp_term_38 x ≤ compute_fourier_comp_term_38 y := by
  dsimp [compute_fourier_comp_term_38]
  have h1 : x ^ 38 / 38 * 38 ≤ x ^ 38 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_le (x ^ 38) 38
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 38)).2 (Nat.le_trans h1 (Nat.pow_le_pow_left h 38))

/-- Multiplying back by `38` never exceeds `x ^ 38`. -/
theorem compute_fourier_comp_term_38_mul_le (x : Nat) : 38 * compute_fourier_comp_term_38 x ≤ x ^ 38 := by
  exact Nat.mul_div_le (x ^ 38) 38

/-- Euclidean division identity linking quotient `compute_fourier_comp_term_38 x` and remainder. -/
theorem compute_fourier_comp_term_38_div_add_mod (x : Nat) :
    38 * compute_fourier_comp_term_38 x + x ^ 38 % 38 = x ^ 38 := by
  exact Nat.div_add_mod (x ^ 38) 38

/-- Evaluation at `1` equals `1 / 38`. -/
theorem compute_fourier_comp_term_38_one : compute_fourier_comp_term_38 1 = 0 := by
  simp [compute_fourier_comp_term_38]

#guard compute_fourier_comp_term_38 0 == 0
#guard compute_fourier_comp_term_38 1 == 0
#eval compute_fourier_comp_term_38 1
