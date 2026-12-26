/-! # Pade approximant (order 3001)
Formal Lean 4 verification for `compute_pade_approx_3001` in rational approximation.
-/

/-- Linear recurrence model `x * 3001 + 3001` for Pade approximant order 3001. -/
def compute_pade_approx_3001 (x : Nat) : Nat :=
  x * 3001 + 3001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_3001_pos (x : Nat) : compute_pade_approx_3001 x > 0 := by
  dsimp [compute_pade_approx_3001]
  omega

/-- Base value at zero equals `3001`. -/
theorem compute_pade_approx_3001_zero : compute_pade_approx_3001 0 = 3001 := by
  simp [compute_pade_approx_3001]

/-- Constant-step recurrence `compute_pade_approx_3001 (x + 1) = compute_pade_approx_3001 x + 3001`. -/
theorem compute_pade_approx_3001_succ (x : Nat) : compute_pade_approx_3001 (x + 1) = compute_pade_approx_3001 x + 3001 := by
  dsimp [compute_pade_approx_3001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_3001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_3001 x < compute_pade_approx_3001 y := by
  dsimp [compute_pade_approx_3001]
  omega

/-- Injectivity of `compute_pade_approx_3001` on `Nat`. -/
theorem compute_pade_approx_3001_injective {x y : Nat} (h : compute_pade_approx_3001 x = compute_pade_approx_3001 y) : x = y := by
  dsimp [compute_pade_approx_3001] at h
  omega

/-- Factorization `compute_pade_approx_3001 x = 3001 * (x + 1)`. -/
theorem compute_pade_approx_3001_factor (x : Nat) : compute_pade_approx_3001 x = 3001 * (x + 1) := by
  dsimp [compute_pade_approx_3001]
  omega

/-- Divisibility: `3001` divides every value of `compute_pade_approx_3001`. -/
theorem compute_pade_approx_3001_dvd (x : Nat) : 3001 ∣ compute_pade_approx_3001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_3001]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_3001_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_3001 x ≤ compute_pade_approx_3001 y := by
  dsimp [compute_pade_approx_3001]
  omega

#guard compute_pade_approx_3001 0 == 3001
#guard compute_pade_approx_3001 1 == 6002
#guard compute_pade_approx_3001 2 == 9003
#eval compute_pade_approx_3001 2
