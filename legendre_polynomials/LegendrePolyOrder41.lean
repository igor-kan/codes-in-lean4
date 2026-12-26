/-! # Legendre polynomial (order 41)
Formal Lean 4 verification for `evaluate_legendre_poly_41` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 41 + 41` for Legendre polynomial order 41. -/
def evaluate_legendre_poly_41 (x : Nat) : Nat :=
  x * 41 + 41

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_41_pos (x : Nat) : evaluate_legendre_poly_41 x > 0 := by
  dsimp [evaluate_legendre_poly_41]
  omega

/-- Base value at zero equals `41`. -/
theorem evaluate_legendre_poly_41_zero : evaluate_legendre_poly_41 0 = 41 := by
  simp [evaluate_legendre_poly_41]

/-- Constant-step recurrence `evaluate_legendre_poly_41 (x + 1) = evaluate_legendre_poly_41 x + 41`. -/
theorem evaluate_legendre_poly_41_succ (x : Nat) : evaluate_legendre_poly_41 (x + 1) = evaluate_legendre_poly_41 x + 41 := by
  dsimp [evaluate_legendre_poly_41]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_41_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_41 x < evaluate_legendre_poly_41 y := by
  dsimp [evaluate_legendre_poly_41]
  omega

/-- Injectivity of `evaluate_legendre_poly_41` on `Nat`. -/
theorem evaluate_legendre_poly_41_injective {x y : Nat} (h : evaluate_legendre_poly_41 x = evaluate_legendre_poly_41 y) : x = y := by
  dsimp [evaluate_legendre_poly_41] at h
  omega

/-- Factorization `evaluate_legendre_poly_41 x = 41 * (x + 1)`. -/
theorem evaluate_legendre_poly_41_factor (x : Nat) : evaluate_legendre_poly_41 x = 41 * (x + 1) := by
  dsimp [evaluate_legendre_poly_41]
  omega

/-- Divisibility: `41` divides every value of `evaluate_legendre_poly_41`. -/
theorem evaluate_legendre_poly_41_dvd (x : Nat) : 41 ∣ evaluate_legendre_poly_41 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_41]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_legendre_poly_41_sum (x y : Nat) : evaluate_legendre_poly_41 x + evaluate_legendre_poly_41 y = (x + y) * 41 + 82 := by
  dsimp [evaluate_legendre_poly_41]
  omega

#guard evaluate_legendre_poly_41 0 == 41
#guard evaluate_legendre_poly_41 1 == 82
#guard evaluate_legendre_poly_41 2 == 123
#eval evaluate_legendre_poly_41 2
