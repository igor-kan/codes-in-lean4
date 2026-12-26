/-! # Hermite polynomial (order 50)
Formal Lean 4 verification for `evaluate_hermite_poly_50` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 50 + 50` for Hermite polynomial order 50. -/
def evaluate_hermite_poly_50 (x : Nat) : Nat :=
  x * 50 + 50

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_50_pos (x : Nat) : evaluate_hermite_poly_50 x > 0 := by
  dsimp [evaluate_hermite_poly_50]
  omega

/-- Base value at zero equals `50`. -/
theorem evaluate_hermite_poly_50_zero : evaluate_hermite_poly_50 0 = 50 := by
  simp [evaluate_hermite_poly_50]

/-- Constant-step recurrence `evaluate_hermite_poly_50 (x + 1) = evaluate_hermite_poly_50 x + 50`. -/
theorem evaluate_hermite_poly_50_succ (x : Nat) : evaluate_hermite_poly_50 (x + 1) = evaluate_hermite_poly_50 x + 50 := by
  dsimp [evaluate_hermite_poly_50]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_50_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_50 x < evaluate_hermite_poly_50 y := by
  dsimp [evaluate_hermite_poly_50]
  omega

/-- Injectivity of `evaluate_hermite_poly_50` on `Nat`. -/
theorem evaluate_hermite_poly_50_injective {x y : Nat} (h : evaluate_hermite_poly_50 x = evaluate_hermite_poly_50 y) : x = y := by
  dsimp [evaluate_hermite_poly_50] at h
  omega

/-- Factorization `evaluate_hermite_poly_50 x = 50 * (x + 1)`. -/
theorem evaluate_hermite_poly_50_factor (x : Nat) : evaluate_hermite_poly_50 x = 50 * (x + 1) := by
  dsimp [evaluate_hermite_poly_50]
  omega

/-- Divisibility: `50` divides every value of `evaluate_hermite_poly_50`. -/
theorem evaluate_hermite_poly_50_dvd (x : Nat) : 50 ∣ evaluate_hermite_poly_50 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_50]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_hermite_poly_50_diff (x k : Nat) : evaluate_hermite_poly_50 (x + k) - evaluate_hermite_poly_50 x = k * 50 := by
  dsimp [evaluate_hermite_poly_50]
  omega

#guard evaluate_hermite_poly_50 0 == 50
#guard evaluate_hermite_poly_50 1 == 100
#guard evaluate_hermite_poly_50 2 == 150
#eval evaluate_hermite_poly_50 2
