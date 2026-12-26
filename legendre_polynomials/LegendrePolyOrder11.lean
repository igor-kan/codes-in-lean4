/-! # Legendre polynomial (order 11)
Formal Lean 4 verification for `evaluate_legendre_poly_11` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 11 + 11` for Legendre polynomial order 11. -/
def evaluate_legendre_poly_11 (x : Nat) : Nat :=
  x * 11 + 11

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_11_pos (x : Nat) : evaluate_legendre_poly_11 x > 0 := by
  dsimp [evaluate_legendre_poly_11]
  omega

/-- Base value at zero equals `11`. -/
theorem evaluate_legendre_poly_11_zero : evaluate_legendre_poly_11 0 = 11 := by
  simp [evaluate_legendre_poly_11]

/-- Constant-step recurrence `evaluate_legendre_poly_11 (x + 1) = evaluate_legendre_poly_11 x + 11`. -/
theorem evaluate_legendre_poly_11_succ (x : Nat) : evaluate_legendre_poly_11 (x + 1) = evaluate_legendre_poly_11 x + 11 := by
  dsimp [evaluate_legendre_poly_11]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_11_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_11 x < evaluate_legendre_poly_11 y := by
  dsimp [evaluate_legendre_poly_11]
  omega

/-- Injectivity of `evaluate_legendre_poly_11` on `Nat`. -/
theorem evaluate_legendre_poly_11_injective {x y : Nat} (h : evaluate_legendre_poly_11 x = evaluate_legendre_poly_11 y) : x = y := by
  dsimp [evaluate_legendre_poly_11] at h
  omega

/-- Factorization `evaluate_legendre_poly_11 x = 11 * (x + 1)`. -/
theorem evaluate_legendre_poly_11_factor (x : Nat) : evaluate_legendre_poly_11 x = 11 * (x + 1) := by
  dsimp [evaluate_legendre_poly_11]
  omega

/-- Divisibility: `11` divides every value of `evaluate_legendre_poly_11`. -/
theorem evaluate_legendre_poly_11_dvd (x : Nat) : 11 ∣ evaluate_legendre_poly_11 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_11]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_legendre_poly_11_sum (x y : Nat) : evaluate_legendre_poly_11 x + evaluate_legendre_poly_11 y = (x + y) * 11 + 22 := by
  dsimp [evaluate_legendre_poly_11]
  omega

#guard evaluate_legendre_poly_11 0 == 11
#guard evaluate_legendre_poly_11 1 == 22
#guard evaluate_legendre_poly_11 2 == 33
#eval evaluate_legendre_poly_11 2
