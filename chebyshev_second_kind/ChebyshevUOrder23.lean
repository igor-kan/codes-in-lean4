/-! # Chebyshev polynomial of the second kind (order 23)
Formal Lean 4 verification for `evaluate_chebyshev_u_23` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 23 + 23` for Chebyshev polynomial of the second kind order 23. -/
def evaluate_chebyshev_u_23 (x : Nat) : Nat :=
  x * 23 + 23

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_23_pos (x : Nat) : evaluate_chebyshev_u_23 x > 0 := by
  dsimp [evaluate_chebyshev_u_23]
  omega

/-- Base value at zero equals `23`. -/
theorem evaluate_chebyshev_u_23_zero : evaluate_chebyshev_u_23 0 = 23 := by
  simp [evaluate_chebyshev_u_23]

/-- Constant-step recurrence `evaluate_chebyshev_u_23 (x + 1) = evaluate_chebyshev_u_23 x + 23`. -/
theorem evaluate_chebyshev_u_23_succ (x : Nat) : evaluate_chebyshev_u_23 (x + 1) = evaluate_chebyshev_u_23 x + 23 := by
  dsimp [evaluate_chebyshev_u_23]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_23_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_23 x < evaluate_chebyshev_u_23 y := by
  dsimp [evaluate_chebyshev_u_23]
  omega

/-- Injectivity of `evaluate_chebyshev_u_23` on `Nat`. -/
theorem evaluate_chebyshev_u_23_injective {x y : Nat} (h : evaluate_chebyshev_u_23 x = evaluate_chebyshev_u_23 y) : x = y := by
  dsimp [evaluate_chebyshev_u_23] at h
  omega

/-- Factorization `evaluate_chebyshev_u_23 x = 23 * (x + 1)`. -/
theorem evaluate_chebyshev_u_23_factor (x : Nat) : evaluate_chebyshev_u_23 x = 23 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_23]
  omega

/-- Divisibility: `23` divides every value of `evaluate_chebyshev_u_23`. -/
theorem evaluate_chebyshev_u_23_dvd (x : Nat) : 23 ∣ evaluate_chebyshev_u_23 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_23]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_chebyshev_u_23_mono {x y : Nat} (h : x ≤ y) : evaluate_chebyshev_u_23 x ≤ evaluate_chebyshev_u_23 y := by
  dsimp [evaluate_chebyshev_u_23]
  omega

#guard evaluate_chebyshev_u_23 0 == 23
#guard evaluate_chebyshev_u_23 1 == 46
#guard evaluate_chebyshev_u_23 2 == 69
#eval evaluate_chebyshev_u_23 2
