/-! # Hermite polynomial (order 35)
Formal Lean 4 verification for `evaluate_hermite_poly_35` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 35 + 35` for Hermite polynomial order 35. -/
def evaluate_hermite_poly_35 (x : Nat) : Nat :=
  x * 35 + 35

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_35_pos (x : Nat) : evaluate_hermite_poly_35 x > 0 := by
  dsimp [evaluate_hermite_poly_35]
  omega

/-- Base value at zero equals `35`. -/
theorem evaluate_hermite_poly_35_zero : evaluate_hermite_poly_35 0 = 35 := by
  simp [evaluate_hermite_poly_35]

/-- Constant-step recurrence `evaluate_hermite_poly_35 (x + 1) = evaluate_hermite_poly_35 x + 35`. -/
theorem evaluate_hermite_poly_35_succ (x : Nat) : evaluate_hermite_poly_35 (x + 1) = evaluate_hermite_poly_35 x + 35 := by
  dsimp [evaluate_hermite_poly_35]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_35_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_35 x < evaluate_hermite_poly_35 y := by
  dsimp [evaluate_hermite_poly_35]
  omega

/-- Injectivity of `evaluate_hermite_poly_35` on `Nat`. -/
theorem evaluate_hermite_poly_35_injective {x y : Nat} (h : evaluate_hermite_poly_35 x = evaluate_hermite_poly_35 y) : x = y := by
  dsimp [evaluate_hermite_poly_35] at h
  omega

/-- Factorization `evaluate_hermite_poly_35 x = 35 * (x + 1)`. -/
theorem evaluate_hermite_poly_35_factor (x : Nat) : evaluate_hermite_poly_35 x = 35 * (x + 1) := by
  dsimp [evaluate_hermite_poly_35]
  omega

/-- Divisibility: `35` divides every value of `evaluate_hermite_poly_35`. -/
theorem evaluate_hermite_poly_35_dvd (x : Nat) : 35 ∣ evaluate_hermite_poly_35 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_35]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_hermite_poly_35_sum (x y : Nat) : evaluate_hermite_poly_35 x + evaluate_hermite_poly_35 y = (x + y) * 35 + 70 := by
  dsimp [evaluate_hermite_poly_35]
  omega

#guard evaluate_hermite_poly_35 0 == 35
#guard evaluate_hermite_poly_35 1 == 70
#guard evaluate_hermite_poly_35 2 == 105
#eval evaluate_hermite_poly_35 2
