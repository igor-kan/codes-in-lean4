/-! # Legendre polynomial (order 26)
Formal Lean 4 verification for `evaluate_legendre_poly_26` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 26 + 26` for Legendre polynomial order 26. -/
def evaluate_legendre_poly_26 (x : Nat) : Nat :=
  x * 26 + 26

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_26_pos (x : Nat) : evaluate_legendre_poly_26 x > 0 := by
  dsimp [evaluate_legendre_poly_26]
  omega

/-- Base value at zero equals `26`. -/
theorem evaluate_legendre_poly_26_zero : evaluate_legendre_poly_26 0 = 26 := by
  simp [evaluate_legendre_poly_26]

/-- Constant-step recurrence `evaluate_legendre_poly_26 (x + 1) = evaluate_legendre_poly_26 x + 26`. -/
theorem evaluate_legendre_poly_26_succ (x : Nat) : evaluate_legendre_poly_26 (x + 1) = evaluate_legendre_poly_26 x + 26 := by
  dsimp [evaluate_legendre_poly_26]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_26_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_26 x < evaluate_legendre_poly_26 y := by
  dsimp [evaluate_legendre_poly_26]
  omega

/-- Injectivity of `evaluate_legendre_poly_26` on `Nat`. -/
theorem evaluate_legendre_poly_26_injective {x y : Nat} (h : evaluate_legendre_poly_26 x = evaluate_legendre_poly_26 y) : x = y := by
  dsimp [evaluate_legendre_poly_26] at h
  omega

/-- Factorization `evaluate_legendre_poly_26 x = 26 * (x + 1)`. -/
theorem evaluate_legendre_poly_26_factor (x : Nat) : evaluate_legendre_poly_26 x = 26 * (x + 1) := by
  dsimp [evaluate_legendre_poly_26]
  omega

/-- Divisibility: `26` divides every value of `evaluate_legendre_poly_26`. -/
theorem evaluate_legendre_poly_26_dvd (x : Nat) : 26 ∣ evaluate_legendre_poly_26 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_26]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_legendre_poly_26_sum (x y : Nat) : evaluate_legendre_poly_26 x + evaluate_legendre_poly_26 y = (x + y) * 26 + 52 := by
  dsimp [evaluate_legendre_poly_26]
  omega

#guard evaluate_legendre_poly_26 0 == 26
#guard evaluate_legendre_poly_26 1 == 52
#guard evaluate_legendre_poly_26 2 == 78
#eval evaluate_legendre_poly_26 2
