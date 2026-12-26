/-! # Pade approximant (order 3006)
Formal Lean 4 verification for `compute_pade_approx_3006` in rational approximation.
-/

/-- Linear recurrence model `x * 3006 + 3006` for Pade approximant order 3006. -/
def compute_pade_approx_3006 (x : Nat) : Nat :=
  x * 3006 + 3006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_3006_pos (x : Nat) : compute_pade_approx_3006 x > 0 := by
  dsimp [compute_pade_approx_3006]
  omega

/-- Base value at zero equals `3006`. -/
theorem compute_pade_approx_3006_zero : compute_pade_approx_3006 0 = 3006 := by
  simp [compute_pade_approx_3006]

/-- Constant-step recurrence `compute_pade_approx_3006 (x + 1) = compute_pade_approx_3006 x + 3006`. -/
theorem compute_pade_approx_3006_succ (x : Nat) : compute_pade_approx_3006 (x + 1) = compute_pade_approx_3006 x + 3006 := by
  dsimp [compute_pade_approx_3006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_3006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_3006 x < compute_pade_approx_3006 y := by
  dsimp [compute_pade_approx_3006]
  omega

/-- Injectivity of `compute_pade_approx_3006` on `Nat`. -/
theorem compute_pade_approx_3006_injective {x y : Nat} (h : compute_pade_approx_3006 x = compute_pade_approx_3006 y) : x = y := by
  dsimp [compute_pade_approx_3006] at h
  omega

/-- Factorization `compute_pade_approx_3006 x = 3006 * (x + 1)`. -/
theorem compute_pade_approx_3006_factor (x : Nat) : compute_pade_approx_3006 x = 3006 * (x + 1) := by
  dsimp [compute_pade_approx_3006]
  omega

/-- Divisibility: `3006` divides every value of `compute_pade_approx_3006`. -/
theorem compute_pade_approx_3006_dvd (x : Nat) : 3006 ∣ compute_pade_approx_3006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_3006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_3006_sum (x y : Nat) : compute_pade_approx_3006 x + compute_pade_approx_3006 y = (x + y) * 3006 + 6012 := by
  dsimp [compute_pade_approx_3006]
  omega

#guard compute_pade_approx_3006 0 == 3006
#guard compute_pade_approx_3006 1 == 6012
#guard compute_pade_approx_3006 2 == 9018
#eval compute_pade_approx_3006 2
