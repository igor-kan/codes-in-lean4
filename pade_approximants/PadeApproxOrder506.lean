/-! # Pade approximant (order 506)
Formal Lean 4 verification for `compute_pade_approx_506` in rational approximation.
-/

/-- Linear recurrence model `x * 506 + 506` for Pade approximant order 506. -/
def compute_pade_approx_506 (x : Nat) : Nat :=
  x * 506 + 506

/-- Positivity for every natural input. -/
theorem compute_pade_approx_506_pos (x : Nat) : compute_pade_approx_506 x > 0 := by
  dsimp [compute_pade_approx_506]
  omega

/-- Base value at zero equals `506`. -/
theorem compute_pade_approx_506_zero : compute_pade_approx_506 0 = 506 := by
  simp [compute_pade_approx_506]

/-- Constant-step recurrence `compute_pade_approx_506 (x + 1) = compute_pade_approx_506 x + 506`. -/
theorem compute_pade_approx_506_succ (x : Nat) : compute_pade_approx_506 (x + 1) = compute_pade_approx_506 x + 506 := by
  dsimp [compute_pade_approx_506]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_506_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_506 x < compute_pade_approx_506 y := by
  dsimp [compute_pade_approx_506]
  omega

/-- Injectivity of `compute_pade_approx_506` on `Nat`. -/
theorem compute_pade_approx_506_injective {x y : Nat} (h : compute_pade_approx_506 x = compute_pade_approx_506 y) : x = y := by
  dsimp [compute_pade_approx_506] at h
  omega

/-- Factorization `compute_pade_approx_506 x = 506 * (x + 1)`. -/
theorem compute_pade_approx_506_factor (x : Nat) : compute_pade_approx_506 x = 506 * (x + 1) := by
  dsimp [compute_pade_approx_506]
  omega

/-- Divisibility: `506` divides every value of `compute_pade_approx_506`. -/
theorem compute_pade_approx_506_dvd (x : Nat) : 506 ∣ compute_pade_approx_506 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_506]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_506_sum (x y : Nat) : compute_pade_approx_506 x + compute_pade_approx_506 y = (x + y) * 506 + 1012 := by
  dsimp [compute_pade_approx_506]
  omega

#guard compute_pade_approx_506 0 == 506
#guard compute_pade_approx_506 1 == 1012
#guard compute_pade_approx_506 2 == 1518
#eval compute_pade_approx_506 2
