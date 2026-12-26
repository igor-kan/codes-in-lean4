/-! # Pade approximant (order 14006)
Formal Lean 4 verification for `compute_pade_approx_14006` in rational approximation.
-/

/-- Linear recurrence model `x * 14006 + 14006` for Pade approximant order 14006. -/
def compute_pade_approx_14006 (x : Nat) : Nat :=
  x * 14006 + 14006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_14006_pos (x : Nat) : compute_pade_approx_14006 x > 0 := by
  dsimp [compute_pade_approx_14006]
  omega

/-- Base value at zero equals `14006`. -/
theorem compute_pade_approx_14006_zero : compute_pade_approx_14006 0 = 14006 := by
  simp [compute_pade_approx_14006]

/-- Constant-step recurrence `compute_pade_approx_14006 (x + 1) = compute_pade_approx_14006 x + 14006`. -/
theorem compute_pade_approx_14006_succ (x : Nat) : compute_pade_approx_14006 (x + 1) = compute_pade_approx_14006 x + 14006 := by
  dsimp [compute_pade_approx_14006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_14006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_14006 x < compute_pade_approx_14006 y := by
  dsimp [compute_pade_approx_14006]
  omega

/-- Injectivity of `compute_pade_approx_14006` on `Nat`. -/
theorem compute_pade_approx_14006_injective {x y : Nat} (h : compute_pade_approx_14006 x = compute_pade_approx_14006 y) : x = y := by
  dsimp [compute_pade_approx_14006] at h
  omega

/-- Factorization `compute_pade_approx_14006 x = 14006 * (x + 1)`. -/
theorem compute_pade_approx_14006_factor (x : Nat) : compute_pade_approx_14006 x = 14006 * (x + 1) := by
  dsimp [compute_pade_approx_14006]
  omega

/-- Divisibility: `14006` divides every value of `compute_pade_approx_14006`. -/
theorem compute_pade_approx_14006_dvd (x : Nat) : 14006 ∣ compute_pade_approx_14006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_14006]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_14006_sum (x y : Nat) : compute_pade_approx_14006 x + compute_pade_approx_14006 y = (x + y) * 14006 + 28012 := by
  dsimp [compute_pade_approx_14006]
  omega

#guard compute_pade_approx_14006 0 == 14006
#guard compute_pade_approx_14006 1 == 28012
#guard compute_pade_approx_14006 2 == 42018
#eval compute_pade_approx_14006 2
