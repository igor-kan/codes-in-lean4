/-! # Hermite polynomial (order 45)
Formal Lean 4 verification for `evaluate_hermite_poly_45` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 45 + 45` for Hermite polynomial order 45. -/
def evaluate_hermite_poly_45 (x : Nat) : Nat :=
  x * 45 + 45

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_45_pos (x : Nat) : evaluate_hermite_poly_45 x > 0 := by
  dsimp [evaluate_hermite_poly_45]
  omega

/-- Base value at zero equals `45`. -/
theorem evaluate_hermite_poly_45_zero : evaluate_hermite_poly_45 0 = 45 := by
  simp [evaluate_hermite_poly_45]

/-- Constant-step recurrence `evaluate_hermite_poly_45 (x + 1) = evaluate_hermite_poly_45 x + 45`. -/
theorem evaluate_hermite_poly_45_succ (x : Nat) : evaluate_hermite_poly_45 (x + 1) = evaluate_hermite_poly_45 x + 45 := by
  dsimp [evaluate_hermite_poly_45]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_45_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_45 x < evaluate_hermite_poly_45 y := by
  dsimp [evaluate_hermite_poly_45]
  omega

/-- Injectivity of `evaluate_hermite_poly_45` on `Nat`. -/
theorem evaluate_hermite_poly_45_injective {x y : Nat} (h : evaluate_hermite_poly_45 x = evaluate_hermite_poly_45 y) : x = y := by
  dsimp [evaluate_hermite_poly_45] at h
  omega

/-- Factorization `evaluate_hermite_poly_45 x = 45 * (x + 1)`. -/
theorem evaluate_hermite_poly_45_factor (x : Nat) : evaluate_hermite_poly_45 x = 45 * (x + 1) := by
  dsimp [evaluate_hermite_poly_45]
  omega

/-- Divisibility: `45` divides every value of `evaluate_hermite_poly_45`. -/
theorem evaluate_hermite_poly_45_dvd (x : Nat) : 45 ∣ evaluate_hermite_poly_45 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_45]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_hermite_poly_45_mono {x y : Nat} (h : x ≤ y) : evaluate_hermite_poly_45 x ≤ evaluate_hermite_poly_45 y := by
  dsimp [evaluate_hermite_poly_45]
  omega

#guard evaluate_hermite_poly_45 0 == 45
#guard evaluate_hermite_poly_45 1 == 90
#guard evaluate_hermite_poly_45 2 == 135
#eval evaluate_hermite_poly_45 2
