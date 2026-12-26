/-! # Pade approximant (order 8006)
Formal Lean 4 verification for `compute_pade_approx_8006` in rational approximation.
-/

/-- Linear recurrence model `x * 8006 + 8006` for Pade approximant order 8006. -/
def compute_pade_approx_8006 (x : Nat) : Nat :=
  x * 8006 + 8006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_8006_pos (x : Nat) : compute_pade_approx_8006 x > 0 := by
  dsimp [compute_pade_approx_8006]
  omega

/-- Base value at zero equals `8006`. -/
theorem compute_pade_approx_8006_zero : compute_pade_approx_8006 0 = 8006 := by
  simp [compute_pade_approx_8006]

/-- Constant-step recurrence `compute_pade_approx_8006 (x + 1) = compute_pade_approx_8006 x + 8006`. -/
theorem compute_pade_approx_8006_succ (x : Nat) : compute_pade_approx_8006 (x + 1) = compute_pade_approx_8006 x + 8006 := by
  dsimp [compute_pade_approx_8006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_8006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_8006 x < compute_pade_approx_8006 y := by
  dsimp [compute_pade_approx_8006]
  omega

/-- Injectivity of `compute_pade_approx_8006` on `Nat`. -/
theorem compute_pade_approx_8006_injective {x y : Nat} (h : compute_pade_approx_8006 x = compute_pade_approx_8006 y) : x = y := by
  dsimp [compute_pade_approx_8006] at h
  omega

/-- Factorization `compute_pade_approx_8006 x = 8006 * (x + 1)`. -/
theorem compute_pade_approx_8006_factor (x : Nat) : compute_pade_approx_8006 x = 8006 * (x + 1) := by
  dsimp [compute_pade_approx_8006]
  omega

/-- Divisibility: `8006` divides every value of `compute_pade_approx_8006`. -/
theorem compute_pade_approx_8006_dvd (x : Nat) : 8006 ∣ compute_pade_approx_8006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_8006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_8006_sum (x y : Nat) : compute_pade_approx_8006 x + compute_pade_approx_8006 y = (x + y) * 8006 + 16012 := by
  dsimp [compute_pade_approx_8006]
  omega

#guard compute_pade_approx_8006 0 == 8006
#guard compute_pade_approx_8006 1 == 16012
#guard compute_pade_approx_8006 2 == 24018
#eval compute_pade_approx_8006 2
