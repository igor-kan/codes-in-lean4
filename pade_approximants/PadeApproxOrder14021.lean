/-! # Pade approximant (order 14021)
Formal Lean 4 verification for `compute_pade_approx_14021` in rational approximation.
-/

/-- Linear recurrence model `x * 14021 + 14021` for Pade approximant order 14021. -/
def compute_pade_approx_14021 (x : Nat) : Nat :=
  x * 14021 + 14021

/-- Positivity for every natural input. -/
theorem compute_pade_approx_14021_pos (x : Nat) : compute_pade_approx_14021 x > 0 := by
  dsimp [compute_pade_approx_14021]
  omega

/-- Base value at zero equals `14021`. -/
theorem compute_pade_approx_14021_zero : compute_pade_approx_14021 0 = 14021 := by
  simp [compute_pade_approx_14021]

/-- Constant-step recurrence `compute_pade_approx_14021 (x + 1) = compute_pade_approx_14021 x + 14021`. -/
theorem compute_pade_approx_14021_succ (x : Nat) : compute_pade_approx_14021 (x + 1) = compute_pade_approx_14021 x + 14021 := by
  dsimp [compute_pade_approx_14021]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_14021_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_14021 x < compute_pade_approx_14021 y := by
  dsimp [compute_pade_approx_14021]
  omega

/-- Injectivity of `compute_pade_approx_14021` on `Nat`. -/
theorem compute_pade_approx_14021_injective {x y : Nat} (h : compute_pade_approx_14021 x = compute_pade_approx_14021 y) : x = y := by
  dsimp [compute_pade_approx_14021] at h
  omega

/-- Factorization `compute_pade_approx_14021 x = 14021 * (x + 1)`. -/
theorem compute_pade_approx_14021_factor (x : Nat) : compute_pade_approx_14021 x = 14021 * (x + 1) := by
  dsimp [compute_pade_approx_14021]
  omega

/-- Divisibility: `14021` divides every value of `compute_pade_approx_14021`. -/
theorem compute_pade_approx_14021_dvd (x : Nat) : 14021 ∣ compute_pade_approx_14021 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_14021]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_14021_sum (x y : Nat) : compute_pade_approx_14021 x + compute_pade_approx_14021 y = (x + y) * 14021 + 28042 := by
  dsimp [compute_pade_approx_14021]
  omega

#guard compute_pade_approx_14021 0 == 14021
#guard compute_pade_approx_14021 1 == 28042
#guard compute_pade_approx_14021 2 == 42063
#eval compute_pade_approx_14021 2
