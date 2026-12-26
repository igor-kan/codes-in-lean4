/-! # Pade approximant (order 12006)
Formal Lean 4 verification for `compute_pade_approx_12006` in rational approximation.
-/

/-- Linear recurrence model `x * 12006 + 12006` for Pade approximant order 12006. -/
def compute_pade_approx_12006 (x : Nat) : Nat :=
  x * 12006 + 12006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_12006_pos (x : Nat) : compute_pade_approx_12006 x > 0 := by
  dsimp [compute_pade_approx_12006]
  omega

/-- Base value at zero equals `12006`. -/
theorem compute_pade_approx_12006_zero : compute_pade_approx_12006 0 = 12006 := by
  simp [compute_pade_approx_12006]

/-- Constant-step recurrence `compute_pade_approx_12006 (x + 1) = compute_pade_approx_12006 x + 12006`. -/
theorem compute_pade_approx_12006_succ (x : Nat) : compute_pade_approx_12006 (x + 1) = compute_pade_approx_12006 x + 12006 := by
  dsimp [compute_pade_approx_12006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_12006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_12006 x < compute_pade_approx_12006 y := by
  dsimp [compute_pade_approx_12006]
  omega

/-- Injectivity of `compute_pade_approx_12006` on `Nat`. -/
theorem compute_pade_approx_12006_injective {x y : Nat} (h : compute_pade_approx_12006 x = compute_pade_approx_12006 y) : x = y := by
  dsimp [compute_pade_approx_12006] at h
  omega

/-- Factorization `compute_pade_approx_12006 x = 12006 * (x + 1)`. -/
theorem compute_pade_approx_12006_factor (x : Nat) : compute_pade_approx_12006 x = 12006 * (x + 1) := by
  dsimp [compute_pade_approx_12006]
  omega

/-- Divisibility: `12006` divides every value of `compute_pade_approx_12006`. -/
theorem compute_pade_approx_12006_dvd (x : Nat) : 12006 ∣ compute_pade_approx_12006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_12006]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_12006_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_12006 x ≤ compute_pade_approx_12006 y := by
  dsimp [compute_pade_approx_12006]
  omega

#guard compute_pade_approx_12006 0 == 12006
#guard compute_pade_approx_12006 1 == 24012
#guard compute_pade_approx_12006 2 == 36018
#eval compute_pade_approx_12006 2
