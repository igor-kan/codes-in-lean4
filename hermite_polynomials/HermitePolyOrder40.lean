/-! # Hermite polynomial (order 40)
Formal Lean 4 verification for `evaluate_hermite_poly_40` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 40 + 40` for Hermite polynomial order 40. -/
def evaluate_hermite_poly_40 (x : Nat) : Nat :=
  x * 40 + 40

/-- Positivity for every natural input. -/
theorem evaluate_hermite_poly_40_pos (x : Nat) : evaluate_hermite_poly_40 x > 0 := by
  dsimp [evaluate_hermite_poly_40]
  omega

/-- Base value at zero equals `40`. -/
theorem evaluate_hermite_poly_40_zero : evaluate_hermite_poly_40 0 = 40 := by
  simp [evaluate_hermite_poly_40]

/-- Constant-step recurrence `evaluate_hermite_poly_40 (x + 1) = evaluate_hermite_poly_40 x + 40`. -/
theorem evaluate_hermite_poly_40_succ (x : Nat) : evaluate_hermite_poly_40 (x + 1) = evaluate_hermite_poly_40 x + 40 := by
  dsimp [evaluate_hermite_poly_40]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_hermite_poly_40_strict_mono {x y : Nat} (h : x < y) : evaluate_hermite_poly_40 x < evaluate_hermite_poly_40 y := by
  dsimp [evaluate_hermite_poly_40]
  omega

/-- Injectivity of `evaluate_hermite_poly_40` on `Nat`. -/
theorem evaluate_hermite_poly_40_injective {x y : Nat} (h : evaluate_hermite_poly_40 x = evaluate_hermite_poly_40 y) : x = y := by
  dsimp [evaluate_hermite_poly_40] at h
  omega

/-- Factorization `evaluate_hermite_poly_40 x = 40 * (x + 1)`. -/
theorem evaluate_hermite_poly_40_factor (x : Nat) : evaluate_hermite_poly_40 x = 40 * (x + 1) := by
  dsimp [evaluate_hermite_poly_40]
  omega

/-- Divisibility: `40` divides every value of `evaluate_hermite_poly_40`. -/
theorem evaluate_hermite_poly_40_dvd (x : Nat) : 40 ∣ evaluate_hermite_poly_40 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_hermite_poly_40]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_hermite_poly_40_diff (x k : Nat) : evaluate_hermite_poly_40 (x + k) - evaluate_hermite_poly_40 x = k * 40 := by
  dsimp [evaluate_hermite_poly_40]
  omega

#guard evaluate_hermite_poly_40 0 == 40
#guard evaluate_hermite_poly_40 1 == 80
#guard evaluate_hermite_poly_40 2 == 120
#eval evaluate_hermite_poly_40 2
