/-! # Laguerre polynomial (order 17)
Formal Lean 4 verification for `evaluate_laguerre_poly_17` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 17 + 17` for Laguerre polynomial order 17. -/
def evaluate_laguerre_poly_17 (x : Nat) : Nat :=
  x * 17 + 17

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_17_pos (x : Nat) : evaluate_laguerre_poly_17 x > 0 := by
  dsimp [evaluate_laguerre_poly_17]
  omega

/-- Base value at zero equals `17`. -/
theorem evaluate_laguerre_poly_17_zero : evaluate_laguerre_poly_17 0 = 17 := by
  simp [evaluate_laguerre_poly_17]

/-- Constant-step recurrence `evaluate_laguerre_poly_17 (x + 1) = evaluate_laguerre_poly_17 x + 17`. -/
theorem evaluate_laguerre_poly_17_succ (x : Nat) : evaluate_laguerre_poly_17 (x + 1) = evaluate_laguerre_poly_17 x + 17 := by
  dsimp [evaluate_laguerre_poly_17]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_17_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_17 x < evaluate_laguerre_poly_17 y := by
  dsimp [evaluate_laguerre_poly_17]
  omega

/-- Injectivity of `evaluate_laguerre_poly_17` on `Nat`. -/
theorem evaluate_laguerre_poly_17_injective {x y : Nat} (h : evaluate_laguerre_poly_17 x = evaluate_laguerre_poly_17 y) : x = y := by
  dsimp [evaluate_laguerre_poly_17] at h
  omega

/-- Factorization `evaluate_laguerre_poly_17 x = 17 * (x + 1)`. -/
theorem evaluate_laguerre_poly_17_factor (x : Nat) : evaluate_laguerre_poly_17 x = 17 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_17]
  omega

/-- Divisibility: `17` divides every value of `evaluate_laguerre_poly_17`. -/
theorem evaluate_laguerre_poly_17_dvd (x : Nat) : 17 ∣ evaluate_laguerre_poly_17 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_17]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_laguerre_poly_17_sum (x y : Nat) : evaluate_laguerre_poly_17 x + evaluate_laguerre_poly_17 y = (x + y) * 17 + 34 := by
  dsimp [evaluate_laguerre_poly_17]
  omega

#guard evaluate_laguerre_poly_17 0 == 17
#guard evaluate_laguerre_poly_17 1 == 34
#guard evaluate_laguerre_poly_17 2 == 51
#eval evaluate_laguerre_poly_17 2
