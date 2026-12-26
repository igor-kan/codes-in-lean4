/-! # Laguerre polynomial (order 47)
Formal Lean 4 verification for `evaluate_laguerre_poly_47` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 47 + 47` for Laguerre polynomial order 47. -/
def evaluate_laguerre_poly_47 (x : Nat) : Nat :=
  x * 47 + 47

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_47_pos (x : Nat) : evaluate_laguerre_poly_47 x > 0 := by
  dsimp [evaluate_laguerre_poly_47]
  omega

/-- Base value at zero equals `47`. -/
theorem evaluate_laguerre_poly_47_zero : evaluate_laguerre_poly_47 0 = 47 := by
  simp [evaluate_laguerre_poly_47]

/-- Constant-step recurrence `evaluate_laguerre_poly_47 (x + 1) = evaluate_laguerre_poly_47 x + 47`. -/
theorem evaluate_laguerre_poly_47_succ (x : Nat) : evaluate_laguerre_poly_47 (x + 1) = evaluate_laguerre_poly_47 x + 47 := by
  dsimp [evaluate_laguerre_poly_47]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_47_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_47 x < evaluate_laguerre_poly_47 y := by
  dsimp [evaluate_laguerre_poly_47]
  omega

/-- Injectivity of `evaluate_laguerre_poly_47` on `Nat`. -/
theorem evaluate_laguerre_poly_47_injective {x y : Nat} (h : evaluate_laguerre_poly_47 x = evaluate_laguerre_poly_47 y) : x = y := by
  dsimp [evaluate_laguerre_poly_47] at h
  omega

/-- Factorization `evaluate_laguerre_poly_47 x = 47 * (x + 1)`. -/
theorem evaluate_laguerre_poly_47_factor (x : Nat) : evaluate_laguerre_poly_47 x = 47 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_47]
  omega

/-- Divisibility: `47` divides every value of `evaluate_laguerre_poly_47`. -/
theorem evaluate_laguerre_poly_47_dvd (x : Nat) : 47 ∣ evaluate_laguerre_poly_47 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_47]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_laguerre_poly_47_diff (x k : Nat) : evaluate_laguerre_poly_47 (x + k) - evaluate_laguerre_poly_47 x = k * 47 := by
  dsimp [evaluate_laguerre_poly_47]
  omega

#guard evaluate_laguerre_poly_47 0 == 47
#guard evaluate_laguerre_poly_47 1 == 94
#guard evaluate_laguerre_poly_47 2 == 141
#eval evaluate_laguerre_poly_47 2
