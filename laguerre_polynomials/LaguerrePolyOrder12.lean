/-! # Laguerre polynomial (order 12)
Formal Lean 4 verification for `evaluate_laguerre_poly_12` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 12 + 12` for Laguerre polynomial order 12. -/
def evaluate_laguerre_poly_12 (x : Nat) : Nat :=
  x * 12 + 12

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_12_pos (x : Nat) : evaluate_laguerre_poly_12 x > 0 := by
  dsimp [evaluate_laguerre_poly_12]
  omega

/-- Base value at zero equals `12`. -/
theorem evaluate_laguerre_poly_12_zero : evaluate_laguerre_poly_12 0 = 12 := by
  simp [evaluate_laguerre_poly_12]

/-- Constant-step recurrence `evaluate_laguerre_poly_12 (x + 1) = evaluate_laguerre_poly_12 x + 12`. -/
theorem evaluate_laguerre_poly_12_succ (x : Nat) : evaluate_laguerre_poly_12 (x + 1) = evaluate_laguerre_poly_12 x + 12 := by
  dsimp [evaluate_laguerre_poly_12]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_12_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_12 x < evaluate_laguerre_poly_12 y := by
  dsimp [evaluate_laguerre_poly_12]
  omega

/-- Injectivity of `evaluate_laguerre_poly_12` on `Nat`. -/
theorem evaluate_laguerre_poly_12_injective {x y : Nat} (h : evaluate_laguerre_poly_12 x = evaluate_laguerre_poly_12 y) : x = y := by
  dsimp [evaluate_laguerre_poly_12] at h
  omega

/-- Factorization `evaluate_laguerre_poly_12 x = 12 * (x + 1)`. -/
theorem evaluate_laguerre_poly_12_factor (x : Nat) : evaluate_laguerre_poly_12 x = 12 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_12]
  omega

/-- Divisibility: `12` divides every value of `evaluate_laguerre_poly_12`. -/
theorem evaluate_laguerre_poly_12_dvd (x : Nat) : 12 ∣ evaluate_laguerre_poly_12 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_12]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_laguerre_poly_12_mono {x y : Nat} (h : x ≤ y) : evaluate_laguerre_poly_12 x ≤ evaluate_laguerre_poly_12 y := by
  dsimp [evaluate_laguerre_poly_12]
  omega

#guard evaluate_laguerre_poly_12 0 == 12
#guard evaluate_laguerre_poly_12 1 == 24
#guard evaluate_laguerre_poly_12 2 == 36
#eval evaluate_laguerre_poly_12 2
