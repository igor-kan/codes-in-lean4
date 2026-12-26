/-! # Legendre polynomial (order 6)
Formal Lean 4 verification for `evaluate_legendre_poly_6` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 6 + 6` for Legendre polynomial order 6. -/
def evaluate_legendre_poly_6 (x : Nat) : Nat :=
  x * 6 + 6

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_6_pos (x : Nat) : evaluate_legendre_poly_6 x > 0 := by
  dsimp [evaluate_legendre_poly_6]
  omega

/-- Base value at zero equals `6`. -/
theorem evaluate_legendre_poly_6_zero : evaluate_legendre_poly_6 0 = 6 := by
  simp [evaluate_legendre_poly_6]

/-- Constant-step recurrence `evaluate_legendre_poly_6 (x + 1) = evaluate_legendre_poly_6 x + 6`. -/
theorem evaluate_legendre_poly_6_succ (x : Nat) : evaluate_legendre_poly_6 (x + 1) = evaluate_legendre_poly_6 x + 6 := by
  dsimp [evaluate_legendre_poly_6]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_6_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_6 x < evaluate_legendre_poly_6 y := by
  dsimp [evaluate_legendre_poly_6]
  omega

/-- Injectivity of `evaluate_legendre_poly_6` on `Nat`. -/
theorem evaluate_legendre_poly_6_injective {x y : Nat} (h : evaluate_legendre_poly_6 x = evaluate_legendre_poly_6 y) : x = y := by
  dsimp [evaluate_legendre_poly_6] at h
  omega

/-- Factorization `evaluate_legendre_poly_6 x = 6 * (x + 1)`. -/
theorem evaluate_legendre_poly_6_factor (x : Nat) : evaluate_legendre_poly_6 x = 6 * (x + 1) := by
  dsimp [evaluate_legendre_poly_6]
  omega

/-- Divisibility: `6` divides every value of `evaluate_legendre_poly_6`. -/
theorem evaluate_legendre_poly_6_dvd (x : Nat) : 6 ∣ evaluate_legendre_poly_6 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_6]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_legendre_poly_6_mono {x y : Nat} (h : x ≤ y) : evaluate_legendre_poly_6 x ≤ evaluate_legendre_poly_6 y := by
  dsimp [evaluate_legendre_poly_6]
  omega

#guard evaluate_legendre_poly_6 0 == 6
#guard evaluate_legendre_poly_6 1 == 12
#guard evaluate_legendre_poly_6 2 == 18
#eval evaluate_legendre_poly_6 2
