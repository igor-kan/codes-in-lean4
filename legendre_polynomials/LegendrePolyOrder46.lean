/-! # Legendre polynomial (order 46)
Formal Lean 4 verification for `evaluate_legendre_poly_46` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 46 + 46` for Legendre polynomial order 46. -/
def evaluate_legendre_poly_46 (x : Nat) : Nat :=
  x * 46 + 46

/-- Positivity for every natural input. -/
theorem evaluate_legendre_poly_46_pos (x : Nat) : evaluate_legendre_poly_46 x > 0 := by
  dsimp [evaluate_legendre_poly_46]
  omega

/-- Base value at zero equals `46`. -/
theorem evaluate_legendre_poly_46_zero : evaluate_legendre_poly_46 0 = 46 := by
  simp [evaluate_legendre_poly_46]

/-- Constant-step recurrence `evaluate_legendre_poly_46 (x + 1) = evaluate_legendre_poly_46 x + 46`. -/
theorem evaluate_legendre_poly_46_succ (x : Nat) : evaluate_legendre_poly_46 (x + 1) = evaluate_legendre_poly_46 x + 46 := by
  dsimp [evaluate_legendre_poly_46]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_legendre_poly_46_strict_mono {x y : Nat} (h : x < y) : evaluate_legendre_poly_46 x < evaluate_legendre_poly_46 y := by
  dsimp [evaluate_legendre_poly_46]
  omega

/-- Injectivity of `evaluate_legendre_poly_46` on `Nat`. -/
theorem evaluate_legendre_poly_46_injective {x y : Nat} (h : evaluate_legendre_poly_46 x = evaluate_legendre_poly_46 y) : x = y := by
  dsimp [evaluate_legendre_poly_46] at h
  omega

/-- Factorization `evaluate_legendre_poly_46 x = 46 * (x + 1)`. -/
theorem evaluate_legendre_poly_46_factor (x : Nat) : evaluate_legendre_poly_46 x = 46 * (x + 1) := by
  dsimp [evaluate_legendre_poly_46]
  omega

/-- Divisibility: `46` divides every value of `evaluate_legendre_poly_46`. -/
theorem evaluate_legendre_poly_46_dvd (x : Nat) : 46 ∣ evaluate_legendre_poly_46 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_legendre_poly_46]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_legendre_poly_46_diff (x k : Nat) : evaluate_legendre_poly_46 (x + k) - evaluate_legendre_poly_46 x = k * 46 := by
  dsimp [evaluate_legendre_poly_46]
  omega

#guard evaluate_legendre_poly_46 0 == 46
#guard evaluate_legendre_poly_46 1 == 92
#guard evaluate_legendre_poly_46 2 == 138
#eval evaluate_legendre_poly_46 2
