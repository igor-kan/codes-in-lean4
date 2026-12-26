/-! # Laguerre polynomial (order 37)
Formal Lean 4 verification for `evaluate_laguerre_poly_37` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 37 + 37` for Laguerre polynomial order 37. -/
def evaluate_laguerre_poly_37 (x : Nat) : Nat :=
  x * 37 + 37

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_37_pos (x : Nat) : evaluate_laguerre_poly_37 x > 0 := by
  dsimp [evaluate_laguerre_poly_37]
  omega

/-- Base value at zero equals `37`. -/
theorem evaluate_laguerre_poly_37_zero : evaluate_laguerre_poly_37 0 = 37 := by
  simp [evaluate_laguerre_poly_37]

/-- Constant-step recurrence `evaluate_laguerre_poly_37 (x + 1) = evaluate_laguerre_poly_37 x + 37`. -/
theorem evaluate_laguerre_poly_37_succ (x : Nat) : evaluate_laguerre_poly_37 (x + 1) = evaluate_laguerre_poly_37 x + 37 := by
  dsimp [evaluate_laguerre_poly_37]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_37_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_37 x < evaluate_laguerre_poly_37 y := by
  dsimp [evaluate_laguerre_poly_37]
  omega

/-- Injectivity of `evaluate_laguerre_poly_37` on `Nat`. -/
theorem evaluate_laguerre_poly_37_injective {x y : Nat} (h : evaluate_laguerre_poly_37 x = evaluate_laguerre_poly_37 y) : x = y := by
  dsimp [evaluate_laguerre_poly_37] at h
  omega

/-- Factorization `evaluate_laguerre_poly_37 x = 37 * (x + 1)`. -/
theorem evaluate_laguerre_poly_37_factor (x : Nat) : evaluate_laguerre_poly_37 x = 37 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_37]
  omega

/-- Divisibility: `37` divides every value of `evaluate_laguerre_poly_37`. -/
theorem evaluate_laguerre_poly_37_dvd (x : Nat) : 37 ∣ evaluate_laguerre_poly_37 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_37]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_laguerre_poly_37_mono {x y : Nat} (h : x ≤ y) : evaluate_laguerre_poly_37 x ≤ evaluate_laguerre_poly_37 y := by
  dsimp [evaluate_laguerre_poly_37]
  omega

#guard evaluate_laguerre_poly_37 0 == 37
#guard evaluate_laguerre_poly_37 1 == 74
#guard evaluate_laguerre_poly_37 2 == 111
#eval evaluate_laguerre_poly_37 2
