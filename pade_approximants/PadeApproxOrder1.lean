/-! # Pade approximant (order 1)
Formal Lean 4 verification for `compute_pade_approx_1` in rational approximation.
-/

/-- Linear recurrence model `x * 1 + 1` for Pade approximant order 1. -/
def compute_pade_approx_1 (x : Nat) : Nat :=
  x * 1 + 1

/-- Positivity for every natural input. -/
theorem compute_pade_approx_1_pos (x : Nat) : compute_pade_approx_1 x > 0 := by
  dsimp [compute_pade_approx_1]
  omega

/-- Base value at zero equals `1`. -/
theorem compute_pade_approx_1_zero : compute_pade_approx_1 0 = 1 := by
  simp [compute_pade_approx_1]

/-- Constant-step recurrence `compute_pade_approx_1 (x + 1) = compute_pade_approx_1 x + 1`. -/
theorem compute_pade_approx_1_succ (x : Nat) : compute_pade_approx_1 (x + 1) = compute_pade_approx_1 x + 1 := by
  dsimp [compute_pade_approx_1]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_1_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_1 x < compute_pade_approx_1 y := by
  dsimp [compute_pade_approx_1]
  omega

/-- Injectivity of `compute_pade_approx_1` on `Nat`. -/
theorem compute_pade_approx_1_injective {x y : Nat} (h : compute_pade_approx_1 x = compute_pade_approx_1 y) : x = y := by
  dsimp [compute_pade_approx_1] at h
  omega

/-- Factorization `compute_pade_approx_1 x = 1 * (x + 1)`. -/
theorem compute_pade_approx_1_factor (x : Nat) : compute_pade_approx_1 x = 1 * (x + 1) := by
  dsimp [compute_pade_approx_1]
  omega

/-- Divisibility: `1` divides every value of `compute_pade_approx_1`. -/
theorem compute_pade_approx_1_dvd (x : Nat) : 1 ∣ compute_pade_approx_1 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_1]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_1_sum (x y : Nat) : compute_pade_approx_1 x + compute_pade_approx_1 y = (x + y) * 1 + 2 := by
  dsimp [compute_pade_approx_1]
  omega

#guard compute_pade_approx_1 0 == 1
#guard compute_pade_approx_1 1 == 2
#guard compute_pade_approx_1 2 == 3
#eval compute_pade_approx_1 2
