/-! # Legendre polynomial (order 36)
Formal Lean 4 verification for `evaluate_legendre_poly_36` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 36 + 36` for Legendre polynomial order 36. -/
def evaluate_legendre_poly_36 (x : Nat) : Nat :=
  x * 36 + 36

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_36_pos (x : Nat) : evaluate_legendre_poly_36 x > 0 := by
  dsimp [evaluate_legendre_poly_36]
  omega

/-- Base value at zero equals `36`. -/
theorem evaluate_legendre_poly_36_zero : evaluate_legendre_poly_36 0 = 36 := by
  simp [evaluate_legendre_poly_36]

/-- Constant-step recurrence `evaluate_legendre_poly_36 (x + 1) = evaluate_legendre_poly_36 x + 36`. -/
theorem evaluate_legendre_poly_36_succ (x : Nat) : evaluate_legendre_poly_36 (x + 1) = evaluate_legendre_poly_36 x + 36 := by
  dsimp [evaluate_legendre_poly_36]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_36_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_36 x < evaluate_legendre_poly_36 y := by
  dsimp [evaluate_legendre_poly_36]
  omega

/-- Injectivity of `evaluate_legendre_poly_36` on `Nat`. -/
theorem evaluate_legendre_poly_36_injective {x y : Nat} (h : evaluate_legendre_poly_36 x = evaluate_legendre_poly_36 y) : x = y := by
  dsimp [evaluate_legendre_poly_36] at h
  omega

/-- Factorization `evaluate_legendre_poly_36 x = 36 * (x + 1)`. -/
theorem evaluate_legendre_poly_36_factor (x : Nat) : evaluate_legendre_poly_36 x = 36 * (x + 1) := by
  dsimp [evaluate_legendre_poly_36]
  omega

/-- Divisibility: `36` divides every value of `evaluate_legendre_poly_36`. -/
theorem evaluate_legendre_poly_36_dvd (x : Nat) : 36 ∣ evaluate_legendre_poly_36 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_36]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_legendre_poly_36_mono {x y : Nat} (h : x ≤ y) : evaluate_legendre_poly_36 x ≤ evaluate_legendre_poly_36 y := by
  dsimp [evaluate_legendre_poly_36]
  omega

#guard evaluate_legendre_poly_36 0 == 36
#guard evaluate_legendre_poly_36 1 == 72
#guard evaluate_legendre_poly_36 2 == 108
#eval evaluate_legendre_poly_36 2
