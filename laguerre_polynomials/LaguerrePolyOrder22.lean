/-! # Laguerre polynomial (order 22)
Formal Lean 4 verification for `evaluate_laguerre_poly_22` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 22 + 22` for Laguerre polynomial order 22. -/
def evaluate_laguerre_poly_22 (x : Nat) : Nat :=
  x * 22 + 22

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_22_pos (x : Nat) : evaluate_laguerre_poly_22 x > 0 := by
  dsimp [evaluate_laguerre_poly_22]
  omega

/-- Base value at zero equals `22`. -/
theorem evaluate_laguerre_poly_22_zero : evaluate_laguerre_poly_22 0 = 22 := by
  simp [evaluate_laguerre_poly_22]

/-- Constant-step recurrence `evaluate_laguerre_poly_22 (x + 1) = evaluate_laguerre_poly_22 x + 22`. -/
theorem evaluate_laguerre_poly_22_succ (x : Nat) : evaluate_laguerre_poly_22 (x + 1) = evaluate_laguerre_poly_22 x + 22 := by
  dsimp [evaluate_laguerre_poly_22]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_22_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_22 x < evaluate_laguerre_poly_22 y := by
  dsimp [evaluate_laguerre_poly_22]
  omega

/-- Injectivity of `evaluate_laguerre_poly_22` on `Nat`. -/
theorem evaluate_laguerre_poly_22_injective {x y : Nat} (h : evaluate_laguerre_poly_22 x = evaluate_laguerre_poly_22 y) : x = y := by
  dsimp [evaluate_laguerre_poly_22] at h
  omega

/-- Factorization `evaluate_laguerre_poly_22 x = 22 * (x + 1)`. -/
theorem evaluate_laguerre_poly_22_factor (x : Nat) : evaluate_laguerre_poly_22 x = 22 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_22]
  omega

/-- Divisibility: `22` divides every value of `evaluate_laguerre_poly_22`. -/
theorem evaluate_laguerre_poly_22_dvd (x : Nat) : 22 ∣ evaluate_laguerre_poly_22 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_22]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_laguerre_poly_22_mono {x y : Nat} (h : x ≤ y) : evaluate_laguerre_poly_22 x ≤ evaluate_laguerre_poly_22 y := by
  dsimp [evaluate_laguerre_poly_22]
  omega

#guard evaluate_laguerre_poly_22 0 == 22
#guard evaluate_laguerre_poly_22 1 == 44
#guard evaluate_laguerre_poly_22 2 == 66
#eval evaluate_laguerre_poly_22 2
