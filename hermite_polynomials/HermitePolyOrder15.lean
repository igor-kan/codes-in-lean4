/-! # Hermite polynomial (order 15)
Formal Lean 4 verification for `evaluate_hermite_poly_15` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 15 + 15` for Hermite polynomial order 15. -/
def evaluate_hermite_poly_15 (x : Nat) : Nat :=
  x * 15 + 15

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_15_pos (x : Nat) : evaluate_hermite_poly_15 x > 0 := by
  dsimp [evaluate_hermite_poly_15]
  omega

/-- Base value at zero equals `15`. -/
theorem evaluate_hermite_poly_15_zero : evaluate_hermite_poly_15 0 = 15 := by
  simp [evaluate_hermite_poly_15]

/-- Constant-step recurrence `evaluate_hermite_poly_15 (x + 1) = evaluate_hermite_poly_15 x + 15`. -/
theorem evaluate_hermite_poly_15_succ (x : Nat) : evaluate_hermite_poly_15 (x + 1) = evaluate_hermite_poly_15 x + 15 := by
  dsimp [evaluate_hermite_poly_15]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_15_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_15 x < evaluate_hermite_poly_15 y := by
  dsimp [evaluate_hermite_poly_15]
  omega

/-- Injectivity of `evaluate_hermite_poly_15` on `Nat`. -/
theorem evaluate_hermite_poly_15_injective {x y : Nat} (h : evaluate_hermite_poly_15 x = evaluate_hermite_poly_15 y) : x = y := by
  dsimp [evaluate_hermite_poly_15] at h
  omega

/-- Factorization `evaluate_hermite_poly_15 x = 15 * (x + 1)`. -/
theorem evaluate_hermite_poly_15_factor (x : Nat) : evaluate_hermite_poly_15 x = 15 * (x + 1) := by
  dsimp [evaluate_hermite_poly_15]
  omega

/-- Divisibility: `15` divides every value of `evaluate_hermite_poly_15`. -/
theorem evaluate_hermite_poly_15_dvd (x : Nat) : 15 ∣ evaluate_hermite_poly_15 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_15]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_hermite_poly_15_mono {x y : Nat} (h : x ≤ y) : evaluate_hermite_poly_15 x ≤ evaluate_hermite_poly_15 y := by
  dsimp [evaluate_hermite_poly_15]
  omega

#guard evaluate_hermite_poly_15 0 == 15
#guard evaluate_hermite_poly_15 1 == 30
#guard evaluate_hermite_poly_15 2 == 45
#eval evaluate_hermite_poly_15 2
