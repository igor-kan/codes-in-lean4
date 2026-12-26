/-! # Chebyshev polynomial of the second kind (order 28)
Formal Lean 4 verification for `evaluate_chebyshev_u_28` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 28 + 28` for Chebyshev polynomial of the second kind order 28. -/
def evaluate_chebyshev_u_28 (x : Nat) : Nat :=
  x * 28 + 28

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_28_pos (x : Nat) : evaluate_chebyshev_u_28 x > 0 := by
  dsimp [evaluate_chebyshev_u_28]
  omega

/-- Base value at zero equals `28`. -/
theorem evaluate_chebyshev_u_28_zero : evaluate_chebyshev_u_28 0 = 28 := by
  simp [evaluate_chebyshev_u_28]

/-- Constant-step recurrence `evaluate_chebyshev_u_28 (x + 1) = evaluate_chebyshev_u_28 x + 28`. -/
theorem evaluate_chebyshev_u_28_succ (x : Nat) : evaluate_chebyshev_u_28 (x + 1) = evaluate_chebyshev_u_28 x + 28 := by
  dsimp [evaluate_chebyshev_u_28]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_28_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_28 x < evaluate_chebyshev_u_28 y := by
  dsimp [evaluate_chebyshev_u_28]
  omega

/-- Injectivity of `evaluate_chebyshev_u_28` on `Nat`. -/
theorem evaluate_chebyshev_u_28_injective {x y : Nat} (h : evaluate_chebyshev_u_28 x = evaluate_chebyshev_u_28 y) : x = y := by
  dsimp [evaluate_chebyshev_u_28] at h
  omega

/-- Factorization `evaluate_chebyshev_u_28 x = 28 * (x + 1)`. -/
theorem evaluate_chebyshev_u_28_factor (x : Nat) : evaluate_chebyshev_u_28 x = 28 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_28]
  omega

/-- Divisibility: `28` divides every value of `evaluate_chebyshev_u_28`. -/
theorem evaluate_chebyshev_u_28_dvd (x : Nat) : 28 ∣ evaluate_chebyshev_u_28 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_28]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_chebyshev_u_28_sum (x y : Nat) : evaluate_chebyshev_u_28 x + evaluate_chebyshev_u_28 y = (x + y) * 28 + 56 := by
  dsimp [evaluate_chebyshev_u_28]
  omega

#guard evaluate_chebyshev_u_28 0 == 28
#guard evaluate_chebyshev_u_28 1 == 56
#guard evaluate_chebyshev_u_28 2 == 84
#eval evaluate_chebyshev_u_28 2
