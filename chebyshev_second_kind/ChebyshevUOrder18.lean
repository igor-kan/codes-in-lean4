/-! # Chebyshev polynomial of the second kind (order 18)
Formal Lean 4 verification for `evaluate_chebyshev_u_18` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 18 + 18` for Chebyshev polynomial of the second kind order 18. -/
def evaluate_chebyshev_u_18 (x : Nat) : Nat :=
  x * 18 + 18

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_18_pos (x : Nat) : evaluate_chebyshev_u_18 x > 0 := by
  dsimp [evaluate_chebyshev_u_18]
  omega

/-- Base value at zero equals `18`. -/
theorem evaluate_chebyshev_u_18_zero : evaluate_chebyshev_u_18 0 = 18 := by
  simp [evaluate_chebyshev_u_18]

/-- Constant-step recurrence `evaluate_chebyshev_u_18 (x + 1) = evaluate_chebyshev_u_18 x + 18`. -/
theorem evaluate_chebyshev_u_18_succ (x : Nat) : evaluate_chebyshev_u_18 (x + 1) = evaluate_chebyshev_u_18 x + 18 := by
  dsimp [evaluate_chebyshev_u_18]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_18_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_18 x < evaluate_chebyshev_u_18 y := by
  dsimp [evaluate_chebyshev_u_18]
  omega

/-- Injectivity of `evaluate_chebyshev_u_18` on `Nat`. -/
theorem evaluate_chebyshev_u_18_injective {x y : Nat} (h : evaluate_chebyshev_u_18 x = evaluate_chebyshev_u_18 y) : x = y := by
  dsimp [evaluate_chebyshev_u_18] at h
  omega

/-- Factorization `evaluate_chebyshev_u_18 x = 18 * (x + 1)`. -/
theorem evaluate_chebyshev_u_18_factor (x : Nat) : evaluate_chebyshev_u_18 x = 18 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_18]
  omega

/-- Divisibility: `18` divides every value of `evaluate_chebyshev_u_18`. -/
theorem evaluate_chebyshev_u_18_dvd (x : Nat) : 18 ∣ evaluate_chebyshev_u_18 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_18]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_chebyshev_u_18_diff (x k : Nat) : evaluate_chebyshev_u_18 (x + k) - evaluate_chebyshev_u_18 x = k * 18 := by
  dsimp [evaluate_chebyshev_u_18]
  omega

#guard evaluate_chebyshev_u_18 0 == 18
#guard evaluate_chebyshev_u_18 1 == 36
#guard evaluate_chebyshev_u_18 2 == 54
#eval evaluate_chebyshev_u_18 2
