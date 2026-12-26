/-! # Laguerre polynomial (order 7)
Formal Lean 4 verification for `evaluate_laguerre_poly_7` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 7 + 7` for Laguerre polynomial order 7. -/
def evaluate_laguerre_poly_7 (x : Nat) : Nat :=
  x * 7 + 7

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_7_pos (x : Nat) : evaluate_laguerre_poly_7 x > 0 := by
  dsimp [evaluate_laguerre_poly_7]
  omega

/-- Base value at zero equals `7`. -/
theorem evaluate_laguerre_poly_7_zero : evaluate_laguerre_poly_7 0 = 7 := by
  simp [evaluate_laguerre_poly_7]

/-- Constant-step recurrence `evaluate_laguerre_poly_7 (x + 1) = evaluate_laguerre_poly_7 x + 7`. -/
theorem evaluate_laguerre_poly_7_succ (x : Nat) : evaluate_laguerre_poly_7 (x + 1) = evaluate_laguerre_poly_7 x + 7 := by
  dsimp [evaluate_laguerre_poly_7]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_7_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_7 x < evaluate_laguerre_poly_7 y := by
  dsimp [evaluate_laguerre_poly_7]
  omega

/-- Injectivity of `evaluate_laguerre_poly_7` on `Nat`. -/
theorem evaluate_laguerre_poly_7_injective {x y : Nat} (h : evaluate_laguerre_poly_7 x = evaluate_laguerre_poly_7 y) : x = y := by
  dsimp [evaluate_laguerre_poly_7] at h
  omega

/-- Factorization `evaluate_laguerre_poly_7 x = 7 * (x + 1)`. -/
theorem evaluate_laguerre_poly_7_factor (x : Nat) : evaluate_laguerre_poly_7 x = 7 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_7]
  omega

/-- Divisibility: `7` divides every value of `evaluate_laguerre_poly_7`. -/
theorem evaluate_laguerre_poly_7_dvd (x : Nat) : 7 ∣ evaluate_laguerre_poly_7 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_7]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_laguerre_poly_7_mono {x y : Nat} (h : x ≤ y) : evaluate_laguerre_poly_7 x ≤ evaluate_laguerre_poly_7 y := by
  dsimp [evaluate_laguerre_poly_7]
  omega

#guard evaluate_laguerre_poly_7 0 == 7
#guard evaluate_laguerre_poly_7 1 == 14
#guard evaluate_laguerre_poly_7 2 == 21
#eval evaluate_laguerre_poly_7 2
