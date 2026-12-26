/-! # Pade approximant (order 5011)
Formal Lean 4 verification for `compute_pade_approx_5011` in rational approximation.
-/

/-- Linear recurrence model `x * 5011 + 5011` for Pade approximant order 5011. -/
def compute_pade_approx_5011 (x : Nat) : Nat :=
  x * 5011 + 5011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_5011_pos (x : Nat) : compute_pade_approx_5011 x > 0 := by
  dsimp [compute_pade_approx_5011]
  omega

/-- Base value at zero equals `5011`. -/
theorem compute_pade_approx_5011_zero : compute_pade_approx_5011 0 = 5011 := by
  simp [compute_pade_approx_5011]

/-- Constant-step recurrence `compute_pade_approx_5011 (x + 1) = compute_pade_approx_5011 x + 5011`. -/
theorem compute_pade_approx_5011_succ (x : Nat) : compute_pade_approx_5011 (x + 1) = compute_pade_approx_5011 x + 5011 := by
  dsimp [compute_pade_approx_5011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_5011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_5011 x < compute_pade_approx_5011 y := by
  dsimp [compute_pade_approx_5011]
  omega

/-- Injectivity of `compute_pade_approx_5011` on `Nat`. -/
theorem compute_pade_approx_5011_injective {x y : Nat} (h : compute_pade_approx_5011 x = compute_pade_approx_5011 y) : x = y := by
  dsimp [compute_pade_approx_5011] at h
  omega

/-- Factorization `compute_pade_approx_5011 x = 5011 * (x + 1)`. -/
theorem compute_pade_approx_5011_factor (x : Nat) : compute_pade_approx_5011 x = 5011 * (x + 1) := by
  dsimp [compute_pade_approx_5011]
  omega

/-- Divisibility: `5011` divides every value of `compute_pade_approx_5011`. -/
theorem compute_pade_approx_5011_dvd (x : Nat) : 5011 ∣ compute_pade_approx_5011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_5011]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_5011_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_5011 x ≤ compute_pade_approx_5011 y := by
  dsimp [compute_pade_approx_5011]
  omega

#guard compute_pade_approx_5011 0 == 5011
#guard compute_pade_approx_5011 1 == 10022
#guard compute_pade_approx_5011 2 == 15033
#eval compute_pade_approx_5011 2
