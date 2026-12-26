/-! # Pade approximant (order 4021)
Formal Lean 4 verification for `compute_pade_approx_4021` in rational approximation.
-/

/-- Linear recurrence model `x * 4021 + 4021` for Pade approximant order 4021. -/
def compute_pade_approx_4021 (x : Nat) : Nat :=
  x * 4021 + 4021

/-- Positivity for every natural input. -/
theorem compute_pade_approx_4021_pos (x : Nat) : compute_pade_approx_4021 x > 0 := by
  dsimp [compute_pade_approx_4021]
  omega

/-- Base value at zero equals `4021`. -/
theorem compute_pade_approx_4021_zero : compute_pade_approx_4021 0 = 4021 := by
  simp [compute_pade_approx_4021]

/-- Constant-step recurrence `compute_pade_approx_4021 (x + 1) = compute_pade_approx_4021 x + 4021`. -/
theorem compute_pade_approx_4021_succ (x : Nat) : compute_pade_approx_4021 (x + 1) = compute_pade_approx_4021 x + 4021 := by
  dsimp [compute_pade_approx_4021]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_4021_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_4021 x < compute_pade_approx_4021 y := by
  dsimp [compute_pade_approx_4021]
  omega

/-- Injectivity of `compute_pade_approx_4021` on `Nat`. -/
theorem compute_pade_approx_4021_injective {x y : Nat} (h : compute_pade_approx_4021 x = compute_pade_approx_4021 y) : x = y := by
  dsimp [compute_pade_approx_4021] at h
  omega

/-- Factorization `compute_pade_approx_4021 x = 4021 * (x + 1)`. -/
theorem compute_pade_approx_4021_factor (x : Nat) : compute_pade_approx_4021 x = 4021 * (x + 1) := by
  dsimp [compute_pade_approx_4021]
  omega

/-- Divisibility: `4021` divides every value of `compute_pade_approx_4021`. -/
theorem compute_pade_approx_4021_dvd (x : Nat) : 4021 ∣ compute_pade_approx_4021 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_4021]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_4021_sum (x y : Nat) : compute_pade_approx_4021 x + compute_pade_approx_4021 y = (x + y) * 4021 + 8042 := by
  dsimp [compute_pade_approx_4021]
  omega

#guard compute_pade_approx_4021 0 == 4021
#guard compute_pade_approx_4021 1 == 8042
#guard compute_pade_approx_4021 2 == 12063
#eval compute_pade_approx_4021 2
