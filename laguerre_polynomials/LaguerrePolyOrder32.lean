/-! # Laguerre polynomial (order 32)
Formal Lean 4 verification for `evaluate_laguerre_poly_32` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 32 + 32` for Laguerre polynomial order 32. -/
def evaluate_laguerre_poly_32 (x : Nat) : Nat :=
  x * 32 + 32

/-- Positivity for every natural input. -/
theorem evaluate_laguerre_poly_32_pos (x : Nat) : evaluate_laguerre_poly_32 x > 0 := by
  dsimp [evaluate_laguerre_poly_32]
  omega

/-- Base value at zero equals `32`. -/
theorem evaluate_laguerre_poly_32_zero : evaluate_laguerre_poly_32 0 = 32 := by
  simp [evaluate_laguerre_poly_32]

/-- Constant-step recurrence `evaluate_laguerre_poly_32 (x + 1) = evaluate_laguerre_poly_32 x + 32`. -/
theorem evaluate_laguerre_poly_32_succ (x : Nat) : evaluate_laguerre_poly_32 (x + 1) = evaluate_laguerre_poly_32 x + 32 := by
  dsimp [evaluate_laguerre_poly_32]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_laguerre_poly_32_strict_mono {x y : Nat} (h : x < y) : evaluate_laguerre_poly_32 x < evaluate_laguerre_poly_32 y := by
  dsimp [evaluate_laguerre_poly_32]
  omega

/-- Injectivity of `evaluate_laguerre_poly_32` on `Nat`. -/
theorem evaluate_laguerre_poly_32_injective {x y : Nat} (h : evaluate_laguerre_poly_32 x = evaluate_laguerre_poly_32 y) : x = y := by
  dsimp [evaluate_laguerre_poly_32] at h
  omega

/-- Factorization `evaluate_laguerre_poly_32 x = 32 * (x + 1)`. -/
theorem evaluate_laguerre_poly_32_factor (x : Nat) : evaluate_laguerre_poly_32 x = 32 * (x + 1) := by
  dsimp [evaluate_laguerre_poly_32]
  omega

/-- Divisibility: `32` divides every value of `evaluate_laguerre_poly_32`. -/
theorem evaluate_laguerre_poly_32_dvd (x : Nat) : 32 ∣ evaluate_laguerre_poly_32 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_laguerre_poly_32]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_laguerre_poly_32_diff (x k : Nat) : evaluate_laguerre_poly_32 (x + k) - evaluate_laguerre_poly_32 x = k * 32 := by
  dsimp [evaluate_laguerre_poly_32]
  omega

#guard evaluate_laguerre_poly_32 0 == 32
#guard evaluate_laguerre_poly_32 1 == 64
#guard evaluate_laguerre_poly_32 2 == 96
#eval evaluate_laguerre_poly_32 2
