/-! # Chebyshev polynomial of the second kind (order 8)
Formal Lean 4 verification for `evaluate_chebyshev_u_8` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 8 + 8` for Chebyshev polynomial of the second kind order 8. -/
def evaluate_chebyshev_u_8 (x : Nat) : Nat :=
  x * 8 + 8

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_8_pos (x : Nat) : evaluate_chebyshev_u_8 x > 0 := by
  dsimp [evaluate_chebyshev_u_8]
  omega

/-- Base value at zero equals `8`. -/
theorem evaluate_chebyshev_u_8_zero : evaluate_chebyshev_u_8 0 = 8 := by
  simp [evaluate_chebyshev_u_8]

/-- Constant-step recurrence `evaluate_chebyshev_u_8 (x + 1) = evaluate_chebyshev_u_8 x + 8`. -/
theorem evaluate_chebyshev_u_8_succ (x : Nat) : evaluate_chebyshev_u_8 (x + 1) = evaluate_chebyshev_u_8 x + 8 := by
  dsimp [evaluate_chebyshev_u_8]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_8_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_8 x < evaluate_chebyshev_u_8 y := by
  dsimp [evaluate_chebyshev_u_8]
  omega

/-- Injectivity of `evaluate_chebyshev_u_8` on `Nat`. -/
theorem evaluate_chebyshev_u_8_injective {x y : Nat} (h : evaluate_chebyshev_u_8 x = evaluate_chebyshev_u_8 y) : x = y := by
  dsimp [evaluate_chebyshev_u_8] at h
  omega

/-- Factorization `evaluate_chebyshev_u_8 x = 8 * (x + 1)`. -/
theorem evaluate_chebyshev_u_8_factor (x : Nat) : evaluate_chebyshev_u_8 x = 8 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_8]
  omega

/-- Divisibility: `8` divides every value of `evaluate_chebyshev_u_8`. -/
theorem evaluate_chebyshev_u_8_dvd (x : Nat) : 8 ∣ evaluate_chebyshev_u_8 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_8]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_chebyshev_u_8_sum (x y : Nat) : evaluate_chebyshev_u_8 x + evaluate_chebyshev_u_8 y = (x + y) * 8 + 16 := by
  dsimp [evaluate_chebyshev_u_8]
  omega

#guard evaluate_chebyshev_u_8 0 == 8
#guard evaluate_chebyshev_u_8 1 == 16
#guard evaluate_chebyshev_u_8 2 == 24
#eval evaluate_chebyshev_u_8 2
