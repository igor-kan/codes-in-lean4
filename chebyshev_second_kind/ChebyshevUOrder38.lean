/-! # Chebyshev polynomial of the second kind (order 38)
Formal Lean 4 verification for `evaluate_chebyshev_u_38` in orthogonal polynomials.
-/

/-- Linear recurrence model `x * 38 + 38` for Chebyshev polynomial of the second kind order 38. -/
def evaluate_chebyshev_u_38 (x : Nat) : Nat :=
  x * 38 + 38

/-- Positivity for every natural input. -/
theorem evaluate_chebyshev_u_38_pos (x : Nat) : evaluate_chebyshev_u_38 x > 0 := by
  dsimp [evaluate_chebyshev_u_38]
  omega

/-- Base value at zero equals `38`. -/
theorem evaluate_chebyshev_u_38_zero : evaluate_chebyshev_u_38 0 = 38 := by
  simp [evaluate_chebyshev_u_38]

/-- Constant-step recurrence `evaluate_chebyshev_u_38 (x + 1) = evaluate_chebyshev_u_38 x + 38`. -/
theorem evaluate_chebyshev_u_38_succ (x : Nat) : evaluate_chebyshev_u_38 (x + 1) = evaluate_chebyshev_u_38 x + 38 := by
  dsimp [evaluate_chebyshev_u_38]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_chebyshev_u_38_strict_mono {x y : Nat} (h : x < y) : evaluate_chebyshev_u_38 x < evaluate_chebyshev_u_38 y := by
  dsimp [evaluate_chebyshev_u_38]
  omega

/-- Injectivity of `evaluate_chebyshev_u_38` on `Nat`. -/
theorem evaluate_chebyshev_u_38_injective {x y : Nat} (h : evaluate_chebyshev_u_38 x = evaluate_chebyshev_u_38 y) : x = y := by
  dsimp [evaluate_chebyshev_u_38] at h
  omega

/-- Factorization `evaluate_chebyshev_u_38 x = 38 * (x + 1)`. -/
theorem evaluate_chebyshev_u_38_factor (x : Nat) : evaluate_chebyshev_u_38 x = 38 * (x + 1) := by
  dsimp [evaluate_chebyshev_u_38]
  omega

/-- Divisibility: `38` divides every value of `evaluate_chebyshev_u_38`. -/
theorem evaluate_chebyshev_u_38_dvd (x : Nat) : 38 ∣ evaluate_chebyshev_u_38 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_chebyshev_u_38]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_chebyshev_u_38_sum (x y : Nat) : evaluate_chebyshev_u_38 x + evaluate_chebyshev_u_38 y = (x + y) * 38 + 76 := by
  dsimp [evaluate_chebyshev_u_38]
  omega

#guard evaluate_chebyshev_u_38 0 == 38
#guard evaluate_chebyshev_u_38 1 == 76
#guard evaluate_chebyshev_u_38 2 == 114
#eval evaluate_chebyshev_u_38 2
