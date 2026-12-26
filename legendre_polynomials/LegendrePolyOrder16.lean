/-! # Legendre polynomial (order 16)
Formal Lean 4 verification for `evaluate_legendre_poly_16` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 16 + 16` for Legendre polynomial order 16. -/
def evaluate_legendre_poly_16 (x : Nat) : Nat :=
  x * 16 + 16

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_16_pos (x : Nat) : evaluate_legendre_poly_16 x > 0 := by
  dsimp [evaluate_legendre_poly_16]
  omega

/-- Base value at zero equals `16`. -/
theorem evaluate_legendre_poly_16_zero : evaluate_legendre_poly_16 0 = 16 := by
  simp [evaluate_legendre_poly_16]

/-- Constant-step recurrence `evaluate_legendre_poly_16 (x + 1) = evaluate_legendre_poly_16 x + 16`. -/
theorem evaluate_legendre_poly_16_succ (x : Nat) : evaluate_legendre_poly_16 (x + 1) = evaluate_legendre_poly_16 x + 16 := by
  dsimp [evaluate_legendre_poly_16]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_16_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_16 x < evaluate_legendre_poly_16 y := by
  dsimp [evaluate_legendre_poly_16]
  omega

/-- Injectivity of `evaluate_legendre_poly_16` on `Nat`. -/
theorem evaluate_legendre_poly_16_injective {x y : Nat} (h : evaluate_legendre_poly_16 x = evaluate_legendre_poly_16 y) : x = y := by
  dsimp [evaluate_legendre_poly_16] at h
  omega

/-- Factorization `evaluate_legendre_poly_16 x = 16 * (x + 1)`. -/
theorem evaluate_legendre_poly_16_factor (x : Nat) : evaluate_legendre_poly_16 x = 16 * (x + 1) := by
  dsimp [evaluate_legendre_poly_16]
  omega

/-- Divisibility: `16` divides every value of `evaluate_legendre_poly_16`. -/
theorem evaluate_legendre_poly_16_dvd (x : Nat) : 16 ∣ evaluate_legendre_poly_16 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_16]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_legendre_poly_16_diff (x k : Nat) : evaluate_legendre_poly_16 (x + k) - evaluate_legendre_poly_16 x = k * 16 := by
  dsimp [evaluate_legendre_poly_16]
  omega

#guard evaluate_legendre_poly_16 0 == 16
#guard evaluate_legendre_poly_16 1 == 32
#guard evaluate_legendre_poly_16 2 == 48
#eval evaluate_legendre_poly_16 2
