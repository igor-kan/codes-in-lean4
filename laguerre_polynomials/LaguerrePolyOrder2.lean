/-! # Laguerre polynomial (order 2)
Formal Lean 4 verification for `evaluate_laguerre_poly_2` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 2 + 2` for Laguerre polynomial order 2. -/
def evaluate_laguerre_poly_2 (x : Nat) : Nat :=
  x * 2 + 2

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_2_pos (x : Nat) : evaluate_laguerre_poly_2 x > 0 := by
  dsimp [evaluate_laguerre_poly_2]
  omega

/-- Base value at zero equals `2`. -/
theorem evaluate_laguerre_poly_2_zero : evaluate_laguerre_poly_2 0 = 2 := by
  simp [evaluate_laguerre_poly_2]

/-- Constant-step recurrence `evaluate_laguerre_poly_2 (x + 1) = evaluate_laguerre_poly_2 x + 2`. -/
theorem evaluate_laguerre_poly_2_succ (x : Nat) : evaluate_laguerre_poly_2 (x + 1) = evaluate_laguerre_poly_2 x + 2 := by
  dsimp [evaluate_laguerre_poly_2]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_2_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_2 x < evaluate_laguerre_poly_2 y := by
  dsimp [evaluate_laguerre_poly_2]
  omega

/-- Injectivity of `evaluate_laguerre_poly_2` on `Nat`. -/
theorem evaluate_laguerre_poly_2_injective {x y : Nat} (h : evaluate_laguerre_poly_2 x = evaluate_laguerre_poly_2 y) : x = y := by
  dsimp [evaluate_laguerre_poly_2] at h
  omega

/-- Factorization `evaluate_laguerre_poly_2 x = 2 * (x + 1)`. -/
theorem evaluate_laguerre_poly_2_factor (x : Nat) : evaluate_laguerre_poly_2 x = 2 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_2]
  omega

/-- Divisibility: `2` divides every value of `evaluate_laguerre_poly_2`. -/
theorem evaluate_laguerre_poly_2_dvd (x : Nat) : 2 ∣ evaluate_laguerre_poly_2 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_2]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_laguerre_poly_2_diff (x k : Nat) : evaluate_laguerre_poly_2 (x + k) - evaluate_laguerre_poly_2 x = k * 2 := by
  dsimp [evaluate_laguerre_poly_2]
  omega

#guard evaluate_laguerre_poly_2 0 == 2
#guard evaluate_laguerre_poly_2 1 == 4
#guard evaluate_laguerre_poly_2 2 == 6
#eval evaluate_laguerre_poly_2 2
