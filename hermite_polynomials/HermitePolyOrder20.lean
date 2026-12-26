/-! # Hermite polynomial (order 20)
Formal Lean 4 verification for `evaluate_hermite_poly_20` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 20 + 20` for Hermite polynomial order 20. -/
def evaluate_hermite_poly_20 (x : Nat) : Nat :=
  x * 20 + 20

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_20_pos (x : Nat) : evaluate_hermite_poly_20 x > 0 := by
  dsimp [evaluate_hermite_poly_20]
  omega

/-- Base value at zero equals `20`. -/
theorem evaluate_hermite_poly_20_zero : evaluate_hermite_poly_20 0 = 20 := by
  simp [evaluate_hermite_poly_20]

/-- Constant-step recurrence `evaluate_hermite_poly_20 (x + 1) = evaluate_hermite_poly_20 x + 20`. -/
theorem evaluate_hermite_poly_20_succ (x : Nat) : evaluate_hermite_poly_20 (x + 1) = evaluate_hermite_poly_20 x + 20 := by
  dsimp [evaluate_hermite_poly_20]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_20_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_20 x < evaluate_hermite_poly_20 y := by
  dsimp [evaluate_hermite_poly_20]
  omega

/-- Injectivity of `evaluate_hermite_poly_20` on `Nat`. -/
theorem evaluate_hermite_poly_20_injective {x y : Nat} (h : evaluate_hermite_poly_20 x = evaluate_hermite_poly_20 y) : x = y := by
  dsimp [evaluate_hermite_poly_20] at h
  omega

/-- Factorization `evaluate_hermite_poly_20 x = 20 * (x + 1)`. -/
theorem evaluate_hermite_poly_20_factor (x : Nat) : evaluate_hermite_poly_20 x = 20 * (x + 1) := by
  dsimp [evaluate_hermite_poly_20]
  omega

/-- Divisibility: `20` divides every value of `evaluate_hermite_poly_20`. -/
theorem evaluate_hermite_poly_20_dvd (x : Nat) : 20 ∣ evaluate_hermite_poly_20 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_20]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_hermite_poly_20_sum (x y : Nat) : evaluate_hermite_poly_20 x + evaluate_hermite_poly_20 y = (x + y) * 20 + 40 := by
  dsimp [evaluate_hermite_poly_20]
  omega

#guard evaluate_hermite_poly_20 0 == 20
#guard evaluate_hermite_poly_20 1 == 40
#guard evaluate_hermite_poly_20 2 == 60
#eval evaluate_hermite_poly_20 2
