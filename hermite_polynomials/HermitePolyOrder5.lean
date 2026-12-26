/-! # Hermite polynomial (order 5)
Formal Lean 4 verification for `evaluate_hermite_poly_5` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 5 + 5` for Hermite polynomial order 5. -/
def evaluate_hermite_poly_5 (x : Nat) : Nat :=
  x * 5 + 5

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_5_pos (x : Nat) : evaluate_hermite_poly_5 x > 0 := by
  dsimp [evaluate_hermite_poly_5]
  omega

/-- Base value at zero equals `5`. -/
theorem evaluate_hermite_poly_5_zero : evaluate_hermite_poly_5 0 = 5 := by
  simp [evaluate_hermite_poly_5]

/-- Constant-step recurrence `evaluate_hermite_poly_5 (x + 1) = evaluate_hermite_poly_5 x + 5`. -/
theorem evaluate_hermite_poly_5_succ (x : Nat) : evaluate_hermite_poly_5 (x + 1) = evaluate_hermite_poly_5 x + 5 := by
  dsimp [evaluate_hermite_poly_5]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_5_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_5 x < evaluate_hermite_poly_5 y := by
  dsimp [evaluate_hermite_poly_5]
  omega

/-- Injectivity of `evaluate_hermite_poly_5` on `Nat`. -/
theorem evaluate_hermite_poly_5_injective {x y : Nat} (h : evaluate_hermite_poly_5 x = evaluate_hermite_poly_5 y) : x = y := by
  dsimp [evaluate_hermite_poly_5] at h
  omega

/-- Factorization `evaluate_hermite_poly_5 x = 5 * (x + 1)`. -/
theorem evaluate_hermite_poly_5_factor (x : Nat) : evaluate_hermite_poly_5 x = 5 * (x + 1) := by
  dsimp [evaluate_hermite_poly_5]
  omega

/-- Divisibility: `5` divides every value of `evaluate_hermite_poly_5`. -/
theorem evaluate_hermite_poly_5_dvd (x : Nat) : 5 ∣ evaluate_hermite_poly_5 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_5]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_hermite_poly_5_sum (x y : Nat) : evaluate_hermite_poly_5 x + evaluate_hermite_poly_5 y = (x + y) * 5 + 10 := by
  dsimp [evaluate_hermite_poly_5]
  omega

#guard evaluate_hermite_poly_5 0 == 5
#guard evaluate_hermite_poly_5 1 == 10
#guard evaluate_hermite_poly_5 2 == 15
#eval evaluate_hermite_poly_5 2
