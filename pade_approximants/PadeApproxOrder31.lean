/-! # Pade approximant (order 31)
Formal Lean 4 verification for `compute_pade_approx_31` in rational approximation.
-/

/-- Linear recurrence model `x * 31 + 31` for Pade approximant order 31. -/
def compute_pade_approx_31 (x : Nat) : Nat :=
  x * 31 + 31

/-- Positivity for every natural input. -/
theorem compute_pade_approx_31_pos (x : Nat) : compute_pade_approx_31 x > 0 := by
  dsimp [compute_pade_approx_31]
  omega

/-- Base value at zero equals `31`. -/
theorem compute_pade_approx_31_zero : compute_pade_approx_31 0 = 31 := by
  simp [compute_pade_approx_31]

/-- Constant-step recurrence `compute_pade_approx_31 (x + 1) = compute_pade_approx_31 x + 31`. -/
theorem compute_pade_approx_31_succ (x : Nat) : compute_pade_approx_31 (x + 1) = compute_pade_approx_31 x + 31 := by
  dsimp [compute_pade_approx_31]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_31_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_31 x < compute_pade_approx_31 y := by
  dsimp [compute_pade_approx_31]
  omega

/-- Injectivity of `compute_pade_approx_31` on `Nat`. -/
theorem compute_pade_approx_31_injective {x y : Nat} (h : compute_pade_approx_31 x = compute_pade_approx_31 y) : x = y := by
  dsimp [compute_pade_approx_31] at h
  omega

/-- Factorization `compute_pade_approx_31 x = 31 * (x + 1)`. -/
theorem compute_pade_approx_31_factor (x : Nat) : compute_pade_approx_31 x = 31 * (x + 1) := by
  dsimp [compute_pade_approx_31]
  omega

/-- Divisibility: `31` divides every value of `compute_pade_approx_31`. -/
theorem compute_pade_approx_31_dvd (x : Nat) : 31 ∣ compute_pade_approx_31 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_31]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_31_sum (x y : Nat) : compute_pade_approx_31 x + compute_pade_approx_31 y = (x + y) * 31 + 62 := by
  dsimp [compute_pade_approx_31]
  omega

#guard compute_pade_approx_31 0 == 31
#guard compute_pade_approx_31 1 == 62
#guard compute_pade_approx_31 2 == 93
#eval compute_pade_approx_31 2
