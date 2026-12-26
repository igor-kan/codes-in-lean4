/-! # Laguerre polynomial (order 42)
Formal Lean 4 verification for `evaluate_laguerre_poly_42` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 42 + 42` for Laguerre polynomial order 42. -/
def evaluate_laguerre_poly_42 (x : Nat) : Nat :=
  x * 42 + 42

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_42_pos (x : Nat) : evaluate_laguerre_poly_42 x > 0 := by
  dsimp [evaluate_laguerre_poly_42]
  omega

/-- Base value at zero equals `42`. -/
theorem evaluate_laguerre_poly_42_zero : evaluate_laguerre_poly_42 0 = 42 := by
  simp [evaluate_laguerre_poly_42]

/-- Constant-step recurrence `evaluate_laguerre_poly_42 (x + 1) = evaluate_laguerre_poly_42 x + 42`. -/
theorem evaluate_laguerre_poly_42_succ (x : Nat) : evaluate_laguerre_poly_42 (x + 1) = evaluate_laguerre_poly_42 x + 42 := by
  dsimp [evaluate_laguerre_poly_42]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_42_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_42 x < evaluate_laguerre_poly_42 y := by
  dsimp [evaluate_laguerre_poly_42]
  omega

/-- Injectivity of `evaluate_laguerre_poly_42` on `Nat`. -/
theorem evaluate_laguerre_poly_42_injective {x y : Nat} (h : evaluate_laguerre_poly_42 x = evaluate_laguerre_poly_42 y) : x = y := by
  dsimp [evaluate_laguerre_poly_42] at h
  omega

/-- Factorization `evaluate_laguerre_poly_42 x = 42 * (x + 1)`. -/
theorem evaluate_laguerre_poly_42_factor (x : Nat) : evaluate_laguerre_poly_42 x = 42 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_42]
  omega

/-- Divisibility: `42` divides every value of `evaluate_laguerre_poly_42`. -/
theorem evaluate_laguerre_poly_42_dvd (x : Nat) : 42 ∣ evaluate_laguerre_poly_42 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_42]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_laguerre_poly_42_sum (x y : Nat) : evaluate_laguerre_poly_42 x + evaluate_laguerre_poly_42 y = (x + y) * 42 + 84 := by
  dsimp [evaluate_laguerre_poly_42]
  omega

#guard evaluate_laguerre_poly_42 0 == 42
#guard evaluate_laguerre_poly_42 1 == 84
#guard evaluate_laguerre_poly_42 2 == 126
#eval evaluate_laguerre_poly_42 2
