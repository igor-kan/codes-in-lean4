/-! # Legendre polynomial (order 1)
Formal Lean 4 verification for `evaluate_legendre_poly_1` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 1 + 1` for Legendre polynomial order 1. -/
def evaluate_legendre_poly_1 (x : Nat) : Nat :=
  x * 1 + 1

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_1_pos (x : Nat) : evaluate_legendre_poly_1 x > 0 := by
  dsimp [evaluate_legendre_poly_1]
  omega

/-- Base value at zero equals `1`. -/
theorem evaluate_legendre_poly_1_zero : evaluate_legendre_poly_1 0 = 1 := by
  simp [evaluate_legendre_poly_1]

/-- Constant-step recurrence `evaluate_legendre_poly_1 (x + 1) = evaluate_legendre_poly_1 x + 1`. -/
theorem evaluate_legendre_poly_1_succ (x : Nat) : evaluate_legendre_poly_1 (x + 1) = evaluate_legendre_poly_1 x + 1 := by
  dsimp [evaluate_legendre_poly_1]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_1_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_1 x < evaluate_legendre_poly_1 y := by
  dsimp [evaluate_legendre_poly_1]
  omega

/-- Injectivity of `evaluate_legendre_poly_1` on `Nat`. -/
theorem evaluate_legendre_poly_1_injective {x y : Nat} (h : evaluate_legendre_poly_1 x = evaluate_legendre_poly_1 y) : x = y := by
  dsimp [evaluate_legendre_poly_1] at h
  omega

/-- Factorization `evaluate_legendre_poly_1 x = 1 * (x + 1)`. -/
theorem evaluate_legendre_poly_1_factor (x : Nat) : evaluate_legendre_poly_1 x = 1 * (x + 1) := by
  dsimp [evaluate_legendre_poly_1]
  omega

/-- Divisibility: `1` divides every value of `evaluate_legendre_poly_1`. -/
theorem evaluate_legendre_poly_1_dvd (x : Nat) : 1 ∣ evaluate_legendre_poly_1 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_1]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_legendre_poly_1_mono {x y : Nat} (h : x ≤ y) : evaluate_legendre_poly_1 x ≤ evaluate_legendre_poly_1 y := by
  dsimp [evaluate_legendre_poly_1]
  omega

#guard evaluate_legendre_poly_1 0 == 1
#guard evaluate_legendre_poly_1 1 == 2
#guard evaluate_legendre_poly_1 2 == 3
#eval evaluate_legendre_poly_1 2
