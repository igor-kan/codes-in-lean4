/-! # Pade approximant (order 12011)
Formal Lean 4 verification for `compute_pade_approx_12011` in rational approximation.
-/

/-- Linear recurrence model `x * 12011 + 12011` for Pade approximant order 12011. -/
def compute_pade_approx_12011 (x : Nat) : Nat :=
  x * 12011 + 12011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_12011_pos (x : Nat) : compute_pade_approx_12011 x > 0 := by
  dsimp [compute_pade_approx_12011]
  omega

/-- Base value at zero equals `12011`. -/
theorem compute_pade_approx_12011_zero : compute_pade_approx_12011 0 = 12011 := by
  simp [compute_pade_approx_12011]

/-- Constant-step recurrence `compute_pade_approx_12011 (x + 1) = compute_pade_approx_12011 x + 12011`. -/
theorem compute_pade_approx_12011_succ (x : Nat) : compute_pade_approx_12011 (x + 1) = compute_pade_approx_12011 x + 12011 := by
  dsimp [compute_pade_approx_12011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_12011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_12011 x < compute_pade_approx_12011 y := by
  dsimp [compute_pade_approx_12011]
  omega

/-- Injectivity of `compute_pade_approx_12011` on `Nat`. -/
theorem compute_pade_approx_12011_injective {x y : Nat} (h : compute_pade_approx_12011 x = compute_pade_approx_12011 y) : x = y := by
  dsimp [compute_pade_approx_12011] at h
  omega

/-- Factorization `compute_pade_approx_12011 x = 12011 * (x + 1)`. -/
theorem compute_pade_approx_12011_factor (x : Nat) : compute_pade_approx_12011 x = 12011 * (x + 1) := by
  dsimp [compute_pade_approx_12011]
  omega

/-- Divisibility: `12011` divides every value of `compute_pade_approx_12011`. -/
theorem compute_pade_approx_12011_dvd (x : Nat) : 12011 ∣ compute_pade_approx_12011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_12011]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_12011_sum (x y : Nat) : compute_pade_approx_12011 x + compute_pade_approx_12011 y = (x + y) * 12011 + 24022 := by
  dsimp [compute_pade_approx_12011]
  omega

#guard compute_pade_approx_12011 0 == 12011
#guard compute_pade_approx_12011 1 == 24022
#guard compute_pade_approx_12011 2 == 36033
#eval compute_pade_approx_12011 2
