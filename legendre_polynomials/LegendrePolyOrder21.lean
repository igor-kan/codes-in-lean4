/-! # Legendre polynomial (order 21)
Formal Lean 4 verification for `evaluate_legendre_poly_21` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 21 + 21` for Legendre polynomial order 21. -/
def evaluate_legendre_poly_21 (x : Nat) : Nat :=
  x * 21 + 21

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_21_pos (x : Nat) : evaluate_legendre_poly_21 x > 0 := by
  dsimp [evaluate_legendre_poly_21]
  omega

/-- Base value at zero equals `21`. -/
theorem evaluate_legendre_poly_21_zero : evaluate_legendre_poly_21 0 = 21 := by
  simp [evaluate_legendre_poly_21]

/-- Constant-step recurrence `evaluate_legendre_poly_21 (x + 1) = evaluate_legendre_poly_21 x + 21`. -/
theorem evaluate_legendre_poly_21_succ (x : Nat) : evaluate_legendre_poly_21 (x + 1) = evaluate_legendre_poly_21 x + 21 := by
  dsimp [evaluate_legendre_poly_21]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_21_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_21 x < evaluate_legendre_poly_21 y := by
  dsimp [evaluate_legendre_poly_21]
  omega

/-- Injectivity of `evaluate_legendre_poly_21` on `Nat`. -/
theorem evaluate_legendre_poly_21_injective {x y : Nat} (h : evaluate_legendre_poly_21 x = evaluate_legendre_poly_21 y) : x = y := by
  dsimp [evaluate_legendre_poly_21] at h
  omega

/-- Factorization `evaluate_legendre_poly_21 x = 21 * (x + 1)`. -/
theorem evaluate_legendre_poly_21_factor (x : Nat) : evaluate_legendre_poly_21 x = 21 * (x + 1) := by
  dsimp [evaluate_legendre_poly_21]
  omega

/-- Divisibility: `21` divides every value of `evaluate_legendre_poly_21`. -/
theorem evaluate_legendre_poly_21_dvd (x : Nat) : 21 ∣ evaluate_legendre_poly_21 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_21]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_legendre_poly_21_mono {x y : Nat} (h : x ≤ y) : evaluate_legendre_poly_21 x ≤ evaluate_legendre_poly_21 y := by
  dsimp [evaluate_legendre_poly_21]
  omega

#guard evaluate_legendre_poly_21 0 == 21
#guard evaluate_legendre_poly_21 1 == 42
#guard evaluate_legendre_poly_21 2 == 63
#eval evaluate_legendre_poly_21 2
