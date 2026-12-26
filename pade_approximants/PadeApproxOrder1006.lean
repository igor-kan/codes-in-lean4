/-! # Pade approximant (order 1006)
Formal Lean 4 verification for `compute_pade_approx_1006` in rational approximation.
-/

/-- Linear recurrence model `x * 1006 + 1006` for Pade approximant order 1006. -/
def compute_pade_approx_1006 (x : Nat) : Nat :=
  x * 1006 + 1006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_1006_pos (x : Nat) : compute_pade_approx_1006 x > 0 := by
  dsimp [compute_pade_approx_1006]
  omega

/-- Base value at zero equals `1006`. -/
theorem compute_pade_approx_1006_zero : compute_pade_approx_1006 0 = 1006 := by
  simp [compute_pade_approx_1006]

/-- Constant-step recurrence `compute_pade_approx_1006 (x + 1) = compute_pade_approx_1006 x + 1006`. -/
theorem compute_pade_approx_1006_succ (x : Nat) : compute_pade_approx_1006 (x + 1) = compute_pade_approx_1006 x + 1006 := by
  dsimp [compute_pade_approx_1006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_1006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_1006 x < compute_pade_approx_1006 y := by
  dsimp [compute_pade_approx_1006]
  omega

/-- Injectivity of `compute_pade_approx_1006` on `Nat`. -/
theorem compute_pade_approx_1006_injective {x y : Nat} (h : compute_pade_approx_1006 x = compute_pade_approx_1006 y) : x = y := by
  dsimp [compute_pade_approx_1006] at h
  omega

/-- Factorization `compute_pade_approx_1006 x = 1006 * (x + 1)`. -/
theorem compute_pade_approx_1006_factor (x : Nat) : compute_pade_approx_1006 x = 1006 * (x + 1) := by
  dsimp [compute_pade_approx_1006]
  omega

/-- Divisibility: `1006` divides every value of `compute_pade_approx_1006`. -/
theorem compute_pade_approx_1006_dvd (x : Nat) : 1006 ∣ compute_pade_approx_1006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_1006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_1006_sum (x y : Nat) : compute_pade_approx_1006 x + compute_pade_approx_1006 y = (x + y) * 1006 + 2012 := by
  dsimp [compute_pade_approx_1006]
  omega

#guard compute_pade_approx_1006 0 == 1006
#guard compute_pade_approx_1006 1 == 2012
#guard compute_pade_approx_1006 2 == 3018
#eval compute_pade_approx_1006 2
