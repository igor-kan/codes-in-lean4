/-! # Pade approximant (order 4006)
Formal Lean 4 verification for `compute_pade_approx_4006` in rational approximation.
-/

/-- Linear recurrence model `x * 4006 + 4006` for Pade approximant order 4006. -/
def compute_pade_approx_4006 (x : Nat) : Nat :=
  x * 4006 + 4006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_4006_pos (x : Nat) : compute_pade_approx_4006 x > 0 := by
  dsimp [compute_pade_approx_4006]
  omega

/-- Base value at zero equals `4006`. -/
theorem compute_pade_approx_4006_zero : compute_pade_approx_4006 0 = 4006 := by
  simp [compute_pade_approx_4006]

/-- Constant-step recurrence `compute_pade_approx_4006 (x + 1) = compute_pade_approx_4006 x + 4006`. -/
theorem compute_pade_approx_4006_succ (x : Nat) : compute_pade_approx_4006 (x + 1) = compute_pade_approx_4006 x + 4006 := by
  dsimp [compute_pade_approx_4006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_4006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_4006 x < compute_pade_approx_4006 y := by
  dsimp [compute_pade_approx_4006]
  omega

/-- Injectivity of `compute_pade_approx_4006` on `Nat`. -/
theorem compute_pade_approx_4006_injective {x y : Nat} (h : compute_pade_approx_4006 x = compute_pade_approx_4006 y) : x = y := by
  dsimp [compute_pade_approx_4006] at h
  omega

/-- Factorization `compute_pade_approx_4006 x = 4006 * (x + 1)`. -/
theorem compute_pade_approx_4006_factor (x : Nat) : compute_pade_approx_4006 x = 4006 * (x + 1) := by
  dsimp [compute_pade_approx_4006]
  omega

/-- Divisibility: `4006` divides every value of `compute_pade_approx_4006`. -/
theorem compute_pade_approx_4006_dvd (x : Nat) : 4006 ∣ compute_pade_approx_4006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_4006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_4006_sum (x y : Nat) : compute_pade_approx_4006 x + compute_pade_approx_4006 y = (x + y) * 4006 + 8012 := by
  dsimp [compute_pade_approx_4006]
  omega

#guard compute_pade_approx_4006 0 == 4006
#guard compute_pade_approx_4006 1 == 8012
#guard compute_pade_approx_4006 2 == 12018
#eval compute_pade_approx_4006 2
