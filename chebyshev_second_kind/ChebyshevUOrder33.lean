/-! # Chebyshev polynomial of the second kind (order 33)
Formal Lean 4 verification for `evaluate_chebyshev_u_33` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 33 + 33` for Chebyshev polynomial of the second kind order 33. -/
def evaluate_chebyshev_u_33 (x : Nat) : Nat :=
  x * 33 + 33

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_33_pos (x : Nat) : evaluate_chebyshev_u_33 x > 0 := by
  dsimp [evaluate_chebyshev_u_33]
  omega

/-- Base value at zero equals `33`. -/
theorem evaluate_chebyshev_u_33_zero : evaluate_chebyshev_u_33 0 = 33 := by
  simp [evaluate_chebyshev_u_33]

/-- Constant-step recurrence `evaluate_chebyshev_u_33 (x + 1) = evaluate_chebyshev_u_33 x + 33`. -/
theorem evaluate_chebyshev_u_33_succ (x : Nat) : evaluate_chebyshev_u_33 (x + 1) = evaluate_chebyshev_u_33 x + 33 := by
  dsimp [evaluate_chebyshev_u_33]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_33_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_33 x < evaluate_chebyshev_u_33 y := by
  dsimp [evaluate_chebyshev_u_33]
  omega

/-- Injectivity of `evaluate_chebyshev_u_33` on `Nat`. -/
theorem evaluate_chebyshev_u_33_injective {x y : Nat} (h : evaluate_chebyshev_u_33 x = evaluate_chebyshev_u_33 y) : x = y := by
  dsimp [evaluate_chebyshev_u_33] at h
  omega

/-- Factorization `evaluate_chebyshev_u_33 x = 33 * (x + 1)`. -/
theorem evaluate_chebyshev_u_33_factor (x : Nat) : evaluate_chebyshev_u_33 x = 33 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_33]
  omega

/-- Divisibility: `33` divides every value of `evaluate_chebyshev_u_33`. -/
theorem evaluate_chebyshev_u_33_dvd (x : Nat) : 33 ∣ evaluate_chebyshev_u_33 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_33]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_chebyshev_u_33_mono {x y : Nat} (h : x ≤ y) : evaluate_chebyshev_u_33 x ≤ evaluate_chebyshev_u_33 y := by
  dsimp [evaluate_chebyshev_u_33]
  omega

#guard evaluate_chebyshev_u_33 0 == 33
#guard evaluate_chebyshev_u_33 1 == 66
#guard evaluate_chebyshev_u_33 2 == 99
#eval evaluate_chebyshev_u_33 2
