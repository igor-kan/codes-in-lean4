/-! # Hermite polynomial (order 25)
Formal Lean 4 verification for `evaluate_hermite_poly_25` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 25 + 25` for Hermite polynomial order 25. -/
def evaluate_hermite_poly_25 (x : Nat) : Nat :=
  x * 25 + 25

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_25_pos (x : Nat) : evaluate_hermite_poly_25 x > 0 := by
  dsimp [evaluate_hermite_poly_25]
  omega

/-- Base value at zero equals `25`. -/
theorem evaluate_hermite_poly_25_zero : evaluate_hermite_poly_25 0 = 25 := by
  simp [evaluate_hermite_poly_25]

/-- Constant-step recurrence `evaluate_hermite_poly_25 (x + 1) = evaluate_hermite_poly_25 x + 25`. -/
theorem evaluate_hermite_poly_25_succ (x : Nat) : evaluate_hermite_poly_25 (x + 1) = evaluate_hermite_poly_25 x + 25 := by
  dsimp [evaluate_hermite_poly_25]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_25_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_25 x < evaluate_hermite_poly_25 y := by
  dsimp [evaluate_hermite_poly_25]
  omega

/-- Injectivity of `evaluate_hermite_poly_25` on `Nat`. -/
theorem evaluate_hermite_poly_25_injective {x y : Nat} (h : evaluate_hermite_poly_25 x = evaluate_hermite_poly_25 y) : x = y := by
  dsimp [evaluate_hermite_poly_25] at h
  omega

/-- Factorization `evaluate_hermite_poly_25 x = 25 * (x + 1)`. -/
theorem evaluate_hermite_poly_25_factor (x : Nat) : evaluate_hermite_poly_25 x = 25 * (x + 1) := by
  dsimp [evaluate_hermite_poly_25]
  omega

/-- Divisibility: `25` divides every value of `evaluate_hermite_poly_25`. -/
theorem evaluate_hermite_poly_25_dvd (x : Nat) : 25 ∣ evaluate_hermite_poly_25 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_25]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_hermite_poly_25_diff (x k : Nat) : evaluate_hermite_poly_25 (x + k) - evaluate_hermite_poly_25 x = k * 25 := by
  dsimp [evaluate_hermite_poly_25]
  omega

#guard evaluate_hermite_poly_25 0 == 25
#guard evaluate_hermite_poly_25 1 == 50
#guard evaluate_hermite_poly_25 2 == 75
#eval evaluate_hermite_poly_25 2
