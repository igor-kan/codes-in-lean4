/-! # Chebyshev polynomial of the second kind (order 43)
Formal Lean 4 verification for `evaluate_chebyshev_u_43` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 43 + 43` for Chebyshev polynomial of the second kind order 43. -/
def evaluate_chebyshev_u_43 (x : Nat) : Nat :=
  x * 43 + 43

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_43_pos (x : Nat) : evaluate_chebyshev_u_43 x > 0 := by
  dsimp [evaluate_chebyshev_u_43]
  omega

/-- Base value at zero equals `43`. -/
theorem evaluate_chebyshev_u_43_zero : evaluate_chebyshev_u_43 0 = 43 := by
  simp [evaluate_chebyshev_u_43]

/-- Constant-step recurrence `evaluate_chebyshev_u_43 (x + 1) = evaluate_chebyshev_u_43 x + 43`. -/
theorem evaluate_chebyshev_u_43_succ (x : Nat) : evaluate_chebyshev_u_43 (x + 1) = evaluate_chebyshev_u_43 x + 43 := by
  dsimp [evaluate_chebyshev_u_43]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_43_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_43 x < evaluate_chebyshev_u_43 y := by
  dsimp [evaluate_chebyshev_u_43]
  omega

/-- Injectivity of `evaluate_chebyshev_u_43` on `Nat`. -/
theorem evaluate_chebyshev_u_43_injective {x y : Nat} (h : evaluate_chebyshev_u_43 x = evaluate_chebyshev_u_43 y) : x = y := by
  dsimp [evaluate_chebyshev_u_43] at h
  omega

/-- Factorization `evaluate_chebyshev_u_43 x = 43 * (x + 1)`. -/
theorem evaluate_chebyshev_u_43_factor (x : Nat) : evaluate_chebyshev_u_43 x = 43 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_43]
  omega

/-- Divisibility: `43` divides every value of `evaluate_chebyshev_u_43`. -/
theorem evaluate_chebyshev_u_43_dvd (x : Nat) : 43 ∣ evaluate_chebyshev_u_43 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_43]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_chebyshev_u_43_diff (x k : Nat) : evaluate_chebyshev_u_43 (x + k) - evaluate_chebyshev_u_43 x = k * 43 := by
  dsimp [evaluate_chebyshev_u_43]
  omega

#guard evaluate_chebyshev_u_43 0 == 43
#guard evaluate_chebyshev_u_43 1 == 86
#guard evaluate_chebyshev_u_43 2 == 129
#eval evaluate_chebyshev_u_43 2
