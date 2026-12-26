/-! # Pade approximant (order 2001)
Formal Lean 4 verification for `compute_pade_approx_2001` in rational approximation.
-/

/-- Linear recurrence model `x * 2001 + 2001` for Pade approximant order 2001. -/
def compute_pade_approx_2001 (x : Nat) : Nat :=
  x * 2001 + 2001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_2001_pos (x : Nat) : compute_pade_approx_2001 x > 0 := by
  dsimp [compute_pade_approx_2001]
  omega

/-- Base value at zero equals `2001`. -/
theorem compute_pade_approx_2001_zero : compute_pade_approx_2001 0 = 2001 := by
  simp [compute_pade_approx_2001]

/-- Constant-step recurrence `compute_pade_approx_2001 (x + 1) = compute_pade_approx_2001 x + 2001`. -/
theorem compute_pade_approx_2001_succ (x : Nat) : compute_pade_approx_2001 (x + 1) = compute_pade_approx_2001 x + 2001 := by
  dsimp [compute_pade_approx_2001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_2001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_2001 x < compute_pade_approx_2001 y := by
  dsimp [compute_pade_approx_2001]
  omega

/-- Injectivity of `compute_pade_approx_2001` on `Nat`. -/
theorem compute_pade_approx_2001_injective {x y : Nat} (h : compute_pade_approx_2001 x = compute_pade_approx_2001 y) : x = y := by
  dsimp [compute_pade_approx_2001] at h
  omega

/-- Factorization `compute_pade_approx_2001 x = 2001 * (x + 1)`. -/
theorem compute_pade_approx_2001_factor (x : Nat) : compute_pade_approx_2001 x = 2001 * (x + 1) := by
  dsimp [compute_pade_approx_2001]
  omega

/-- Divisibility: `2001` divides every value of `compute_pade_approx_2001`. -/
theorem compute_pade_approx_2001_dvd (x : Nat) : 2001 ∣ compute_pade_approx_2001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_2001]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_2001_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_2001 x ≤ compute_pade_approx_2001 y := by
  dsimp [compute_pade_approx_2001]
  omega

#guard compute_pade_approx_2001 0 == 2001
#guard compute_pade_approx_2001 1 == 4002
#guard compute_pade_approx_2001 2 == 6003
#eval compute_pade_approx_2001 2
