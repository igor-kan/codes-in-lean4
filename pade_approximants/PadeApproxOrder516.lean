/-! # Pade approximant (order 516)
Formal Lean 4 verification for `compute_pade_approx_516` in rational approximation.
-/

/-- Linear recurrence model `x * 516 + 516` for Pade approximant order 516. -/
def compute_pade_approx_516 (x : Nat) : Nat :=
  x * 516 + 516

/-- Positivity for every natural input. -/
theorem compute_pade_approx_516_pos (x : Nat) : compute_pade_approx_516 x > 0 := by
  dsimp [compute_pade_approx_516]
  omega

/-- Base value at zero equals `516`. -/
theorem compute_pade_approx_516_zero : compute_pade_approx_516 0 = 516 := by
  simp [compute_pade_approx_516]

/-- Constant-step recurrence `compute_pade_approx_516 (x + 1) = compute_pade_approx_516 x + 516`. -/
theorem compute_pade_approx_516_succ (x : Nat) : compute_pade_approx_516 (x + 1) = compute_pade_approx_516 x + 516 := by
  dsimp [compute_pade_approx_516]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_516_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_516 x < compute_pade_approx_516 y := by
  dsimp [compute_pade_approx_516]
  omega

/-- Injectivity of `compute_pade_approx_516` on `Nat`. -/
theorem compute_pade_approx_516_injective {x y : Nat} (h : compute_pade_approx_516 x = compute_pade_approx_516 y) : x = y := by
  dsimp [compute_pade_approx_516] at h
  omega

/-- Factorization `compute_pade_approx_516 x = 516 * (x + 1)`. -/
theorem compute_pade_approx_516_factor (x : Nat) : compute_pade_approx_516 x = 516 * (x + 1) := by
  dsimp [compute_pade_approx_516]
  omega

/-- Divisibility: `516` divides every value of `compute_pade_approx_516`. -/
theorem compute_pade_approx_516_dvd (x : Nat) : 516 ∣ compute_pade_approx_516 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_516]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_516_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_516 x ≤ compute_pade_approx_516 y := by
  dsimp [compute_pade_approx_516]
  omega

#guard compute_pade_approx_516 0 == 516
#guard compute_pade_approx_516 1 == 1032
#guard compute_pade_approx_516 2 == 1548
#eval compute_pade_approx_516 2
