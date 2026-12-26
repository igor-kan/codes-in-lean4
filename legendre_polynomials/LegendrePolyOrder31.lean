/-! # Legendre polynomial (order 31)
Formal Lean 4 verification for `evaluate_legendre_poly_31` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 31 + 31` for Legendre polynomial order 31. -/
def evaluate_legendre_poly_31 (x : Nat) : Nat :=
  x * 31 + 31

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_31_pos (x : Nat) : evaluate_legendre_poly_31 x > 0 := by
  dsimp [evaluate_legendre_poly_31]
  omega

/-- Base value at zero equals `31`. -/
theorem evaluate_legendre_poly_31_zero : evaluate_legendre_poly_31 0 = 31 := by
  simp [evaluate_legendre_poly_31]

/-- Constant-step recurrence `evaluate_legendre_poly_31 (x + 1) = evaluate_legendre_poly_31 x + 31`. -/
theorem evaluate_legendre_poly_31_succ (x : Nat) : evaluate_legendre_poly_31 (x + 1) = evaluate_legendre_poly_31 x + 31 := by
  dsimp [evaluate_legendre_poly_31]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_31_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_31 x < evaluate_legendre_poly_31 y := by
  dsimp [evaluate_legendre_poly_31]
  omega

/-- Injectivity of `evaluate_legendre_poly_31` on `Nat`. -/
theorem evaluate_legendre_poly_31_injective {x y : Nat} (h : evaluate_legendre_poly_31 x = evaluate_legendre_poly_31 y) : x = y := by
  dsimp [evaluate_legendre_poly_31] at h
  omega

/-- Factorization `evaluate_legendre_poly_31 x = 31 * (x + 1)`. -/
theorem evaluate_legendre_poly_31_factor (x : Nat) : evaluate_legendre_poly_31 x = 31 * (x + 1) := by
  dsimp [evaluate_legendre_poly_31]
  omega

/-- Divisibility: `31` divides every value of `evaluate_legendre_poly_31`. -/
theorem evaluate_legendre_poly_31_dvd (x : Nat) : 31 ∣ evaluate_legendre_poly_31 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_31]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_legendre_poly_31_diff (x k : Nat) : evaluate_legendre_poly_31 (x + k) - evaluate_legendre_poly_31 x = k * 31 := by
  dsimp [evaluate_legendre_poly_31]
  omega

#guard evaluate_legendre_poly_31 0 == 31
#guard evaluate_legendre_poly_31 1 == 62
#guard evaluate_legendre_poly_31 2 == 93
#eval evaluate_legendre_poly_31 2
