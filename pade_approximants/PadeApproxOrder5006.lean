/-! # Pade approximant (order 5006)
Formal Lean 4 verification for `compute_pade_approx_5006` in rational approximation.
-/

/-- Linear recurrence model `x * 5006 + 5006` for Pade approximant order 5006. -/
def compute_pade_approx_5006 (x : Nat) : Nat :=
  x * 5006 + 5006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_5006_pos (x : Nat) : compute_pade_approx_5006 x > 0 := by
  dsimp [compute_pade_approx_5006]
  omega

/-- Base value at zero equals `5006`. -/
theorem compute_pade_approx_5006_zero : compute_pade_approx_5006 0 = 5006 := by
  simp [compute_pade_approx_5006]

/-- Constant-step recurrence `compute_pade_approx_5006 (x + 1) = compute_pade_approx_5006 x + 5006`. -/
theorem compute_pade_approx_5006_succ (x : Nat) : compute_pade_approx_5006 (x + 1) = compute_pade_approx_5006 x + 5006 := by
  dsimp [compute_pade_approx_5006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_5006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_5006 x < compute_pade_approx_5006 y := by
  dsimp [compute_pade_approx_5006]
  omega

/-- Injectivity of `compute_pade_approx_5006` on `Nat`. -/
theorem compute_pade_approx_5006_injective {x y : Nat} (h : compute_pade_approx_5006 x = compute_pade_approx_5006 y) : x = y := by
  dsimp [compute_pade_approx_5006] at h
  omega

/-- Factorization `compute_pade_approx_5006 x = 5006 * (x + 1)`. -/
theorem compute_pade_approx_5006_factor (x : Nat) : compute_pade_approx_5006 x = 5006 * (x + 1) := by
  dsimp [compute_pade_approx_5006]
  omega

/-- Divisibility: `5006` divides every value of `compute_pade_approx_5006`. -/
theorem compute_pade_approx_5006_dvd (x : Nat) : 5006 ∣ compute_pade_approx_5006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_5006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_5006_sum (x y : Nat) : compute_pade_approx_5006 x + compute_pade_approx_5006 y = (x + y) * 5006 + 10012 := by
  dsimp [compute_pade_approx_5006]
  omega

#guard compute_pade_approx_5006 0 == 5006
#guard compute_pade_approx_5006 1 == 10012
#guard compute_pade_approx_5006 2 == 15018
#eval compute_pade_approx_5006 2
