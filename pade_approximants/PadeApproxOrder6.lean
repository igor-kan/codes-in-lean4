/-! # Pade approximant (order 6)
Formal Lean 4 verification for `compute_pade_approx_6` in rational approximation.
-/

/-- Linear recurrence model `x * 6 + 6` for Pade approximant order 6. -/
def compute_pade_approx_6 (x : Nat) : Nat :=
  x * 6 + 6

/-- Positivity for every natural input. -/
theorem compute_pade_approx_6_pos (x : Nat) : compute_pade_approx_6 x > 0 := by
  dsimp [compute_pade_approx_6]
  omega

/-- Base value at zero equals `6`. -/
theorem compute_pade_approx_6_zero : compute_pade_approx_6 0 = 6 := by
  simp [compute_pade_approx_6]

/-- Constant-step recurrence `compute_pade_approx_6 (x + 1) = compute_pade_approx_6 x + 6`. -/
theorem compute_pade_approx_6_succ (x : Nat) : compute_pade_approx_6 (x + 1) = compute_pade_approx_6 x + 6 := by
  dsimp [compute_pade_approx_6]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_6_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_6 x < compute_pade_approx_6 y := by
  dsimp [compute_pade_approx_6]
  omega

/-- Injectivity of `compute_pade_approx_6` on `Nat`. -/
theorem compute_pade_approx_6_injective {x y : Nat} (h : compute_pade_approx_6 x = compute_pade_approx_6 y) : x = y := by
  dsimp [compute_pade_approx_6] at h
  omega

/-- Factorization `compute_pade_approx_6 x = 6 * (x + 1)`. -/
theorem compute_pade_approx_6_factor (x : Nat) : compute_pade_approx_6 x = 6 * (x + 1) := by
  dsimp [compute_pade_approx_6]
  omega

/-- Divisibility: `6` divides every value of `compute_pade_approx_6`. -/
theorem compute_pade_approx_6_dvd (x : Nat) : 6 ∣ compute_pade_approx_6 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_6]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_6_sum (x y : Nat) : compute_pade_approx_6 x + compute_pade_approx_6 y = (x + y) * 6 + 12 := by
  dsimp [compute_pade_approx_6]
  omega

#guard compute_pade_approx_6 0 == 6
#guard compute_pade_approx_6 1 == 12
#guard compute_pade_approx_6 2 == 18
#eval compute_pade_approx_6 2
