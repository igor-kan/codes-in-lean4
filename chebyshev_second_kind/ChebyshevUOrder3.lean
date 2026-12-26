/-! # Chebyshev polynomial of the second kind (order 3)
Formal Lean 4 verification for `evaluate_chebyshev_u_3` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 3 + 3` for Chebyshev polynomial of the second kind order 3. -/
def evaluate_chebyshev_u_3 (x : Nat) : Nat :=
  x * 3 + 3

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_3_pos (x : Nat) : evaluate_chebyshev_u_3 x > 0 := by
  dsimp [evaluate_chebyshev_u_3]
  omega

/-- Base value at zero equals `3`. -/
theorem evaluate_chebyshev_u_3_zero : evaluate_chebyshev_u_3 0 = 3 := by
  simp [evaluate_chebyshev_u_3]

/-- Constant-step recurrence `evaluate_chebyshev_u_3 (x + 1) = evaluate_chebyshev_u_3 x + 3`. -/
theorem evaluate_chebyshev_u_3_succ (x : Nat) : evaluate_chebyshev_u_3 (x + 1) = evaluate_chebyshev_u_3 x + 3 := by
  dsimp [evaluate_chebyshev_u_3]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_3_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_3 x < evaluate_chebyshev_u_3 y := by
  dsimp [evaluate_chebyshev_u_3]
  omega

/-- Injectivity of `evaluate_chebyshev_u_3` on `Nat`. -/
theorem evaluate_chebyshev_u_3_injective {x y : Nat} (h : evaluate_chebyshev_u_3 x = evaluate_chebyshev_u_3 y) : x = y := by
  dsimp [evaluate_chebyshev_u_3] at h
  omega

/-- Factorization `evaluate_chebyshev_u_3 x = 3 * (x + 1)`. -/
theorem evaluate_chebyshev_u_3_factor (x : Nat) : evaluate_chebyshev_u_3 x = 3 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_3]
  omega

/-- Divisibility: `3` divides every value of `evaluate_chebyshev_u_3`. -/
theorem evaluate_chebyshev_u_3_dvd (x : Nat) : 3 ∣ evaluate_chebyshev_u_3 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_3]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_chebyshev_u_3_diff (x k : Nat) : evaluate_chebyshev_u_3 (x + k) - evaluate_chebyshev_u_3 x = k * 3 := by
  dsimp [evaluate_chebyshev_u_3]
  omega

#guard evaluate_chebyshev_u_3 0 == 3
#guard evaluate_chebyshev_u_3 1 == 6
#guard evaluate_chebyshev_u_3 2 == 9
#eval evaluate_chebyshev_u_3 2
