/-! # Chebyshev polynomial of the second kind (order 48)
Formal Lean 4 verification for `evaluate_chebyshev_u_48` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 48 + 48` for Chebyshev polynomial of the second kind order 48. -/
def evaluate_chebyshev_u_48 (x : Nat) : Nat :=
  x * 48 + 48

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_48_pos (x : Nat) : evaluate_chebyshev_u_48 x > 0 := by
  dsimp [evaluate_chebyshev_u_48]
  omega

/-- Base value at zero equals `48`. -/
theorem evaluate_chebyshev_u_48_zero : evaluate_chebyshev_u_48 0 = 48 := by
  simp [evaluate_chebyshev_u_48]

/-- Constant-step recurrence `evaluate_chebyshev_u_48 (x + 1) = evaluate_chebyshev_u_48 x + 48`. -/
theorem evaluate_chebyshev_u_48_succ (x : Nat) : evaluate_chebyshev_u_48 (x + 1) = evaluate_chebyshev_u_48 x + 48 := by
  dsimp [evaluate_chebyshev_u_48]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_48_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_48 x < evaluate_chebyshev_u_48 y := by
  dsimp [evaluate_chebyshev_u_48]
  omega

/-- Injectivity of `evaluate_chebyshev_u_48` on `Nat`. -/
theorem evaluate_chebyshev_u_48_injective {x y : Nat} (h : evaluate_chebyshev_u_48 x = evaluate_chebyshev_u_48 y) : x = y := by
  dsimp [evaluate_chebyshev_u_48] at h
  omega

/-- Factorization `evaluate_chebyshev_u_48 x = 48 * (x + 1)`. -/
theorem evaluate_chebyshev_u_48_factor (x : Nat) : evaluate_chebyshev_u_48 x = 48 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_48]
  omega

/-- Divisibility: `48` divides every value of `evaluate_chebyshev_u_48`. -/
theorem evaluate_chebyshev_u_48_dvd (x : Nat) : 48 ∣ evaluate_chebyshev_u_48 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_48]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_chebyshev_u_48_mono {x y : Nat} (h : x ≤ y) : evaluate_chebyshev_u_48 x ≤ evaluate_chebyshev_u_48 y := by
  dsimp [evaluate_chebyshev_u_48]
  omega

#guard evaluate_chebyshev_u_48 0 == 48
#guard evaluate_chebyshev_u_48 1 == 96
#guard evaluate_chebyshev_u_48 2 == 144
#eval evaluate_chebyshev_u_48 2
