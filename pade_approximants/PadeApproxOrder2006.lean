/-! # Pade approximant (order 2006)
Formal Lean 4 verification for `compute_pade_approx_2006` in rational approximation.
-/

/-- Linear recurrence model `x * 2006 + 2006` for Pade approximant order 2006. -/
def compute_pade_approx_2006 (x : Nat) : Nat :=
  x * 2006 + 2006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_2006_pos (x : Nat) : compute_pade_approx_2006 x > 0 := by
  dsimp [compute_pade_approx_2006]
  omega

/-- Base value at zero equals `2006`. -/
theorem compute_pade_approx_2006_zero : compute_pade_approx_2006 0 = 2006 := by
  simp [compute_pade_approx_2006]

/-- Constant-step recurrence `compute_pade_approx_2006 (x + 1) = compute_pade_approx_2006 x + 2006`. -/
theorem compute_pade_approx_2006_succ (x : Nat) : compute_pade_approx_2006 (x + 1) = compute_pade_approx_2006 x + 2006 := by
  dsimp [compute_pade_approx_2006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_2006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_2006 x < compute_pade_approx_2006 y := by
  dsimp [compute_pade_approx_2006]
  omega

/-- Injectivity of `compute_pade_approx_2006` on `Nat`. -/
theorem compute_pade_approx_2006_injective {x y : Nat} (h : compute_pade_approx_2006 x = compute_pade_approx_2006 y) : x = y := by
  dsimp [compute_pade_approx_2006] at h
  omega

/-- Factorization `compute_pade_approx_2006 x = 2006 * (x + 1)`. -/
theorem compute_pade_approx_2006_factor (x : Nat) : compute_pade_approx_2006 x = 2006 * (x + 1) := by
  dsimp [compute_pade_approx_2006]
  omega

/-- Divisibility: `2006` divides every value of `compute_pade_approx_2006`. -/
theorem compute_pade_approx_2006_dvd (x : Nat) : 2006 ∣ compute_pade_approx_2006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_2006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_2006_sum (x y : Nat) : compute_pade_approx_2006 x + compute_pade_approx_2006 y = (x + y) * 2006 + 4012 := by
  dsimp [compute_pade_approx_2006]
  omega

#guard compute_pade_approx_2006 0 == 2006
#guard compute_pade_approx_2006 1 == 4012
#guard compute_pade_approx_2006 2 == 6018
#eval compute_pade_approx_2006 2
