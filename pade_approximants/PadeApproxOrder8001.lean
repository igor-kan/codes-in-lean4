/-! # Pade approximant (order 8001)
Formal Lean 4 verification for `compute_pade_approx_8001` in rational approximation.
-/

/-- Linear recurrence model `x * 8001 + 8001` for Pade approximant order 8001. -/
def compute_pade_approx_8001 (x : Nat) : Nat :=
  x * 8001 + 8001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_8001_pos (x : Nat) : compute_pade_approx_8001 x > 0 := by
  dsimp [compute_pade_approx_8001]
  omega

/-- Base value at zero equals `8001`. -/
theorem compute_pade_approx_8001_zero : compute_pade_approx_8001 0 = 8001 := by
  simp [compute_pade_approx_8001]

/-- Constant-step recurrence `compute_pade_approx_8001 (x + 1) = compute_pade_approx_8001 x + 8001`. -/
theorem compute_pade_approx_8001_succ (x : Nat) : compute_pade_approx_8001 (x + 1) = compute_pade_approx_8001 x + 8001 := by
  dsimp [compute_pade_approx_8001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_8001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_8001 x < compute_pade_approx_8001 y := by
  dsimp [compute_pade_approx_8001]
  omega

/-- Injectivity of `compute_pade_approx_8001` on `Nat`. -/
theorem compute_pade_approx_8001_injective {x y : Nat} (h : compute_pade_approx_8001 x = compute_pade_approx_8001 y) : x = y := by
  dsimp [compute_pade_approx_8001] at h
  omega

/-- Factorization `compute_pade_approx_8001 x = 8001 * (x + 1)`. -/
theorem compute_pade_approx_8001_factor (x : Nat) : compute_pade_approx_8001 x = 8001 * (x + 1) := by
  dsimp [compute_pade_approx_8001]
  omega

/-- Divisibility: `8001` divides every value of `compute_pade_approx_8001`. -/
theorem compute_pade_approx_8001_dvd (x : Nat) : 8001 ∣ compute_pade_approx_8001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_8001]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_8001_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_8001 x ≤ compute_pade_approx_8001 y := by
  dsimp [compute_pade_approx_8001]
  omega

#guard compute_pade_approx_8001 0 == 8001
#guard compute_pade_approx_8001 1 == 16002
#guard compute_pade_approx_8001 2 == 24003
#eval compute_pade_approx_8001 2
