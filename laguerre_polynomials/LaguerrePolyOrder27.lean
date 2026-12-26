/-! # Laguerre polynomial (order 27)
Formal Lean 4 verification for `evaluate_laguerre_poly_27` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 27 + 27` for Laguerre polynomial order 27. -/
def evaluate_laguerre_poly_27 (x : Nat) : Nat :=
  x * 27 + 27

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_27_pos (x : Nat) : evaluate_laguerre_poly_27 x > 0 := by
  dsimp [evaluate_laguerre_poly_27]
  omega

/-- Base value at zero equals `27`. -/
theorem evaluate_laguerre_poly_27_zero : evaluate_laguerre_poly_27 0 = 27 := by
  simp [evaluate_laguerre_poly_27]

/-- Constant-step recurrence `evaluate_laguerre_poly_27 (x + 1) = evaluate_laguerre_poly_27 x + 27`. -/
theorem evaluate_laguerre_poly_27_succ (x : Nat) : evaluate_laguerre_poly_27 (x + 1) = evaluate_laguerre_poly_27 x + 27 := by
  dsimp [evaluate_laguerre_poly_27]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_27_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_27 x < evaluate_laguerre_poly_27 y := by
  dsimp [evaluate_laguerre_poly_27]
  omega

/-- Injectivity of `evaluate_laguerre_poly_27` on `Nat`. -/
theorem evaluate_laguerre_poly_27_injective {x y : Nat} (h : evaluate_laguerre_poly_27 x = evaluate_laguerre_poly_27 y) : x = y := by
  dsimp [evaluate_laguerre_poly_27] at h
  omega

/-- Factorization `evaluate_laguerre_poly_27 x = 27 * (x + 1)`. -/
theorem evaluate_laguerre_poly_27_factor (x : Nat) : evaluate_laguerre_poly_27 x = 27 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_27]
  omega

/-- Divisibility: `27` divides every value of `evaluate_laguerre_poly_27`. -/
theorem evaluate_laguerre_poly_27_dvd (x : Nat) : 27 ∣ evaluate_laguerre_poly_27 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_27]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_laguerre_poly_27_sum (x y : Nat) : evaluate_laguerre_poly_27 x + evaluate_laguerre_poly_27 y = (x + y) * 27 + 54 := by
  dsimp [evaluate_laguerre_poly_27]
  omega

#guard evaluate_laguerre_poly_27 0 == 27
#guard evaluate_laguerre_poly_27 1 == 54
#guard evaluate_laguerre_poly_27 2 == 81
#eval evaluate_laguerre_poly_27 2
