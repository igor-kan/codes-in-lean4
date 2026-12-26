/-! # Pade approximant (order 1001)
Formal Lean 4 verification for `compute_pade_approx_1001` in rational approximation.
-/

/-- Linear recurrence model `x * 1001 + 1001` for Pade approximant order 1001. -/
def compute_pade_approx_1001 (x : Nat) : Nat :=
  x * 1001 + 1001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_1001_pos (x : Nat) : compute_pade_approx_1001 x > 0 := by
  dsimp [compute_pade_approx_1001]
  omega

/-- Base value at zero equals `1001`. -/
theorem compute_pade_approx_1001_zero : compute_pade_approx_1001 0 = 1001 := by
  simp [compute_pade_approx_1001]

/-- Constant-step recurrence `compute_pade_approx_1001 (x + 1) = compute_pade_approx_1001 x + 1001`. -/
theorem compute_pade_approx_1001_succ (x : Nat) : compute_pade_approx_1001 (x + 1) = compute_pade_approx_1001 x + 1001 := by
  dsimp [compute_pade_approx_1001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_1001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_1001 x < compute_pade_approx_1001 y := by
  dsimp [compute_pade_approx_1001]
  omega

/-- Injectivity of `compute_pade_approx_1001` on `Nat`. -/
theorem compute_pade_approx_1001_injective {x y : Nat} (h : compute_pade_approx_1001 x = compute_pade_approx_1001 y) : x = y := by
  dsimp [compute_pade_approx_1001] at h
  omega

/-- Factorization `compute_pade_approx_1001 x = 1001 * (x + 1)`. -/
theorem compute_pade_approx_1001_factor (x : Nat) : compute_pade_approx_1001 x = 1001 * (x + 1) := by
  dsimp [compute_pade_approx_1001]
  omega

/-- Divisibility: `1001` divides every value of `compute_pade_approx_1001`. -/
theorem compute_pade_approx_1001_dvd (x : Nat) : 1001 ∣ compute_pade_approx_1001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_1001]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_1001_sum (x y : Nat) : compute_pade_approx_1001 x + compute_pade_approx_1001 y = (x + y) * 1001 + 2002 := by
  dsimp [compute_pade_approx_1001]
  omega

#guard compute_pade_approx_1001 0 == 1001
#guard compute_pade_approx_1001 1 == 2002
#guard compute_pade_approx_1001 2 == 3003
#eval compute_pade_approx_1001 2
