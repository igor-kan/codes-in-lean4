/-! # Pade approximant (order 8021)
Formal Lean 4 verification for `compute_pade_approx_8021` in rational approximation.
-/

/-- Linear recurrence model `x * 8021 + 8021` for Pade approximant order 8021. -/
def compute_pade_approx_8021 (x : Nat) : Nat :=
  x * 8021 + 8021

/-- Positivity for every natural input. -/
theorem compute_pade_approx_8021_pos (x : Nat) : compute_pade_approx_8021 x > 0 := by
  dsimp [compute_pade_approx_8021]
  omega

/-- Base value at zero equals `8021`. -/
theorem compute_pade_approx_8021_zero : compute_pade_approx_8021 0 = 8021 := by
  simp [compute_pade_approx_8021]

/-- Constant-step recurrence `compute_pade_approx_8021 (x + 1) = compute_pade_approx_8021 x + 8021`. -/
theorem compute_pade_approx_8021_succ (x : Nat) : compute_pade_approx_8021 (x + 1) = compute_pade_approx_8021 x + 8021 := by
  dsimp [compute_pade_approx_8021]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_8021_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_8021 x < compute_pade_approx_8021 y := by
  dsimp [compute_pade_approx_8021]
  omega

/-- Injectivity of `compute_pade_approx_8021` on `Nat`. -/
theorem compute_pade_approx_8021_injective {x y : Nat} (h : compute_pade_approx_8021 x = compute_pade_approx_8021 y) : x = y := by
  dsimp [compute_pade_approx_8021] at h
  omega

/-- Factorization `compute_pade_approx_8021 x = 8021 * (x + 1)`. -/
theorem compute_pade_approx_8021_factor (x : Nat) : compute_pade_approx_8021 x = 8021 * (x + 1) := by
  dsimp [compute_pade_approx_8021]
  omega

/-- Divisibility: `8021` divides every value of `compute_pade_approx_8021`. -/
theorem compute_pade_approx_8021_dvd (x : Nat) : 8021 ∣ compute_pade_approx_8021 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_8021]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_8021_sum (x y : Nat) : compute_pade_approx_8021 x + compute_pade_approx_8021 y = (x + y) * 8021 + 16042 := by
  dsimp [compute_pade_approx_8021]
  omega

#guard compute_pade_approx_8021 0 == 8021
#guard compute_pade_approx_8021 1 == 16042
#guard compute_pade_approx_8021 2 == 24063
#eval compute_pade_approx_8021 2
