/-! # Pade approximant (order 9011)
Formal Lean 4 verification for `compute_pade_approx_9011` in rational approximation.
-/

/-- Linear recurrence model `x * 9011 + 9011` for Pade approximant order 9011. -/
def compute_pade_approx_9011 (x : Nat) : Nat :=
  x * 9011 + 9011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_9011_pos (x : Nat) : compute_pade_approx_9011 x > 0 := by
  dsimp [compute_pade_approx_9011]
  omega

/-- Base value at zero equals `9011`. -/
theorem compute_pade_approx_9011_zero : compute_pade_approx_9011 0 = 9011 := by
  simp [compute_pade_approx_9011]

/-- Constant-step recurrence `compute_pade_approx_9011 (x + 1) = compute_pade_approx_9011 x + 9011`. -/
theorem compute_pade_approx_9011_succ (x : Nat) : compute_pade_approx_9011 (x + 1) = compute_pade_approx_9011 x + 9011 := by
  dsimp [compute_pade_approx_9011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_9011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_9011 x < compute_pade_approx_9011 y := by
  dsimp [compute_pade_approx_9011]
  omega

/-- Injectivity of `compute_pade_approx_9011` on `Nat`. -/
theorem compute_pade_approx_9011_injective {x y : Nat} (h : compute_pade_approx_9011 x = compute_pade_approx_9011 y) : x = y := by
  dsimp [compute_pade_approx_9011] at h
  omega

/-- Factorization `compute_pade_approx_9011 x = 9011 * (x + 1)`. -/
theorem compute_pade_approx_9011_factor (x : Nat) : compute_pade_approx_9011 x = 9011 * (x + 1) := by
  dsimp [compute_pade_approx_9011]
  omega

/-- Divisibility: `9011` divides every value of `compute_pade_approx_9011`. -/
theorem compute_pade_approx_9011_dvd (x : Nat) : 9011 ∣ compute_pade_approx_9011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_9011]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_9011_sum (x y : Nat) : compute_pade_approx_9011 x + compute_pade_approx_9011 y = (x + y) * 9011 + 18022 := by
  dsimp [compute_pade_approx_9011]
  omega

#guard compute_pade_approx_9011 0 == 9011
#guard compute_pade_approx_9011 1 == 18022
#guard compute_pade_approx_9011 2 == 27033
#eval compute_pade_approx_9011 2
