/-! # Pade approximant (order 11)
Formal Lean 4 verification for `compute_pade_approx_11` in rational approximation.
-/

/-- Linear recurrence model `x * 11 + 11` for Pade approximant order 11. -/
def compute_pade_approx_11 (x : Nat) : Nat :=
  x * 11 + 11

/-- Positivity for every natural input. -/
theorem compute_pade_approx_11_pos (x : Nat) : compute_pade_approx_11 x > 0 := by
  dsimp [compute_pade_approx_11]
  omega

/-- Base value at zero equals `11`. -/
theorem compute_pade_approx_11_zero : compute_pade_approx_11 0 = 11 := by
  simp [compute_pade_approx_11]

/-- Constant-step recurrence `compute_pade_approx_11 (x + 1) = compute_pade_approx_11 x + 11`. -/
theorem compute_pade_approx_11_succ (x : Nat) : compute_pade_approx_11 (x + 1) = compute_pade_approx_11 x + 11 := by
  dsimp [compute_pade_approx_11]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_11_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_11 x < compute_pade_approx_11 y := by
  dsimp [compute_pade_approx_11]
  omega

/-- Injectivity of `compute_pade_approx_11` on `Nat`. -/
theorem compute_pade_approx_11_injective {x y : Nat} (h : compute_pade_approx_11 x = compute_pade_approx_11 y) : x = y := by
  dsimp [compute_pade_approx_11] at h
  omega

/-- Factorization `compute_pade_approx_11 x = 11 * (x + 1)`. -/
theorem compute_pade_approx_11_factor (x : Nat) : compute_pade_approx_11 x = 11 * (x + 1) := by
  dsimp [compute_pade_approx_11]
  omega

/-- Divisibility: `11` divides every value of `compute_pade_approx_11`. -/
theorem compute_pade_approx_11_dvd (x : Nat) : 11 ∣ compute_pade_approx_11 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_11]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_11_sum (x y : Nat) : compute_pade_approx_11 x + compute_pade_approx_11 y = (x + y) * 11 + 22 := by
  dsimp [compute_pade_approx_11]
  omega

#guard compute_pade_approx_11 0 == 11
#guard compute_pade_approx_11 1 == 22
#guard compute_pade_approx_11 2 == 33
#eval compute_pade_approx_11 2
