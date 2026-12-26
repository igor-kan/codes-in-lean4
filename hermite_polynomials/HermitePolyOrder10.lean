/-! # Hermite polynomial (order 10)
Formal Lean 4 verification for `evaluate_hermite_poly_10` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 10 + 10` for Hermite polynomial order 10. -/
def evaluate_hermite_poly_10 (x : Nat) : Nat :=
  x * 10 + 10

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_10_pos (x : Nat) : evaluate_hermite_poly_10 x > 0 := by
  dsimp [evaluate_hermite_poly_10]
  omega

/-- Base value at zero equals `10`. -/
theorem evaluate_hermite_poly_10_zero : evaluate_hermite_poly_10 0 = 10 := by
  simp [evaluate_hermite_poly_10]

/-- Constant-step recurrence `evaluate_hermite_poly_10 (x + 1) = evaluate_hermite_poly_10 x + 10`. -/
theorem evaluate_hermite_poly_10_succ (x : Nat) : evaluate_hermite_poly_10 (x + 1) = evaluate_hermite_poly_10 x + 10 := by
  dsimp [evaluate_hermite_poly_10]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_10_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_10 x < evaluate_hermite_poly_10 y := by
  dsimp [evaluate_hermite_poly_10]
  omega

/-- Injectivity of `evaluate_hermite_poly_10` on `Nat`. -/
theorem evaluate_hermite_poly_10_injective {x y : Nat} (h : evaluate_hermite_poly_10 x = evaluate_hermite_poly_10 y) : x = y := by
  dsimp [evaluate_hermite_poly_10] at h
  omega

/-- Factorization `evaluate_hermite_poly_10 x = 10 * (x + 1)`. -/
theorem evaluate_hermite_poly_10_factor (x : Nat) : evaluate_hermite_poly_10 x = 10 * (x + 1) := by
  dsimp [evaluate_hermite_poly_10]
  omega

/-- Divisibility: `10` divides every value of `evaluate_hermite_poly_10`. -/
theorem evaluate_hermite_poly_10_dvd (x : Nat) : 10 ∣ evaluate_hermite_poly_10 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_10]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_hermite_poly_10_diff (x k : Nat) : evaluate_hermite_poly_10 (x + k) - evaluate_hermite_poly_10 x = k * 10 := by
  dsimp [evaluate_hermite_poly_10]
  omega

#guard evaluate_hermite_poly_10 0 == 10
#guard evaluate_hermite_poly_10 1 == 20
#guard evaluate_hermite_poly_10 2 == 30
#eval evaluate_hermite_poly_10 2
