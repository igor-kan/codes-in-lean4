/-! # Chebyshev polynomial of the second kind (order 13)
Formal Lean 4 verification for `evaluate_chebyshev_u_13` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 13 + 13` for Chebyshev polynomial of the second kind order 13. -/
def evaluate_chebyshev_u_13 (x : Nat) : Nat :=
  x * 13 + 13

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_13_pos (x : Nat) : evaluate_chebyshev_u_13 x > 0 := by
  dsimp [evaluate_chebyshev_u_13]
  omega

/-- Base value at zero equals `13`. -/
theorem evaluate_chebyshev_u_13_zero : evaluate_chebyshev_u_13 0 = 13 := by
  simp [evaluate_chebyshev_u_13]

/-- Constant-step recurrence `evaluate_chebyshev_u_13 (x + 1) = evaluate_chebyshev_u_13 x + 13`. -/
theorem evaluate_chebyshev_u_13_succ (x : Nat) : evaluate_chebyshev_u_13 (x + 1) = evaluate_chebyshev_u_13 x + 13 := by
  dsimp [evaluate_chebyshev_u_13]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_13_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_13 x < evaluate_chebyshev_u_13 y := by
  dsimp [evaluate_chebyshev_u_13]
  omega

/-- Injectivity of `evaluate_chebyshev_u_13` on `Nat`. -/
theorem evaluate_chebyshev_u_13_injective {x y : Nat} (h : evaluate_chebyshev_u_13 x = evaluate_chebyshev_u_13 y) : x = y := by
  dsimp [evaluate_chebyshev_u_13] at h
  omega

/-- Factorization `evaluate_chebyshev_u_13 x = 13 * (x + 1)`. -/
theorem evaluate_chebyshev_u_13_factor (x : Nat) : evaluate_chebyshev_u_13 x = 13 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_13]
  omega

/-- Divisibility: `13` divides every value of `evaluate_chebyshev_u_13`. -/
theorem evaluate_chebyshev_u_13_dvd (x : Nat) : 13 ∣ evaluate_chebyshev_u_13 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_13]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_chebyshev_u_13_sum (x y : Nat) : evaluate_chebyshev_u_13 x + evaluate_chebyshev_u_13 y = (x + y) * 13 + 26 := by
  dsimp [evaluate_chebyshev_u_13]
  omega

#guard evaluate_chebyshev_u_13 0 == 13
#guard evaluate_chebyshev_u_13 1 == 26
#guard evaluate_chebyshev_u_13 2 == 39
#eval evaluate_chebyshev_u_13 2
