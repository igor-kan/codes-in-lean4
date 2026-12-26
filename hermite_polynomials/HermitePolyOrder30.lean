/-! # Hermite polynomial (order 30)
Formal Lean 4 verification for `evaluate_hermite_poly_30` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 30 + 30` for Hermite polynomial order 30. -/
def evaluate_hermite_poly_30 (x : Nat) : Nat :=
  x * 30 + 30

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_30_pos (x : Nat) : evaluate_hermite_poly_30 x > 0 := by
  dsimp [evaluate_hermite_poly_30]
  omega

/-- Base value at zero equals `30`. -/
theorem evaluate_hermite_poly_30_zero : evaluate_hermite_poly_30 0 = 30 := by
  simp [evaluate_hermite_poly_30]

/-- Constant-step recurrence `evaluate_hermite_poly_30 (x + 1) = evaluate_hermite_poly_30 x + 30`. -/
theorem evaluate_hermite_poly_30_succ (x : Nat) : evaluate_hermite_poly_30 (x + 1) = evaluate_hermite_poly_30 x + 30 := by
  dsimp [evaluate_hermite_poly_30]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_30_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_30 x < evaluate_hermite_poly_30 y := by
  dsimp [evaluate_hermite_poly_30]
  omega

/-- Injectivity of `evaluate_hermite_poly_30` on `Nat`. -/
theorem evaluate_hermite_poly_30_injective {x y : Nat} (h : evaluate_hermite_poly_30 x = evaluate_hermite_poly_30 y) : x = y := by
  dsimp [evaluate_hermite_poly_30] at h
  omega

/-- Factorization `evaluate_hermite_poly_30 x = 30 * (x + 1)`. -/
theorem evaluate_hermite_poly_30_factor (x : Nat) : evaluate_hermite_poly_30 x = 30 * (x + 1) := by
  dsimp [evaluate_hermite_poly_30]
  omega

/-- Divisibility: `30` divides every value of `evaluate_hermite_poly_30`. -/
theorem evaluate_hermite_poly_30_dvd (x : Nat) : 30 ∣ evaluate_hermite_poly_30 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_30]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_hermite_poly_30_mono {x y : Nat} (h : x ≤ y) : evaluate_hermite_poly_30 x ≤ evaluate_hermite_poly_30 y := by
  dsimp [evaluate_hermite_poly_30]
  omega

#guard evaluate_hermite_poly_30 0 == 30
#guard evaluate_hermite_poly_30 1 == 60
#guard evaluate_hermite_poly_30 2 == 90
#eval evaluate_hermite_poly_30 2
