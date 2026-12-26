/-! # Pade approximant (order 5001)
Formal Lean 4 verification for `compute_pade_approx_5001` in rational approximation.
-/

/-- Linear recurrence model `x * 5001 + 5001` for Pade approximant order 5001. -/
def compute_pade_approx_5001 (x : Nat) : Nat :=
  x * 5001 + 5001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_5001_pos (x : Nat) : compute_pade_approx_5001 x > 0 := by
  dsimp [compute_pade_approx_5001]
  omega

/-- Base value at zero equals `5001`. -/
theorem compute_pade_approx_5001_zero : compute_pade_approx_5001 0 = 5001 := by
  simp [compute_pade_approx_5001]

/-- Constant-step recurrence `compute_pade_approx_5001 (x + 1) = compute_pade_approx_5001 x + 5001`. -/
theorem compute_pade_approx_5001_succ (x : Nat) : compute_pade_approx_5001 (x + 1) = compute_pade_approx_5001 x + 5001 := by
  dsimp [compute_pade_approx_5001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_5001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_5001 x < compute_pade_approx_5001 y := by
  dsimp [compute_pade_approx_5001]
  omega

/-- Injectivity of `compute_pade_approx_5001` on `Nat`. -/
theorem compute_pade_approx_5001_injective {x y : Nat} (h : compute_pade_approx_5001 x = compute_pade_approx_5001 y) : x = y := by
  dsimp [compute_pade_approx_5001] at h
  omega

/-- Factorization `compute_pade_approx_5001 x = 5001 * (x + 1)`. -/
theorem compute_pade_approx_5001_factor (x : Nat) : compute_pade_approx_5001 x = 5001 * (x + 1) := by
  dsimp [compute_pade_approx_5001]
  omega

/-- Divisibility: `5001` divides every value of `compute_pade_approx_5001`. -/
theorem compute_pade_approx_5001_dvd (x : Nat) : 5001 ∣ compute_pade_approx_5001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_5001]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_5001_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_5001 x ≤ compute_pade_approx_5001 y := by
  dsimp [compute_pade_approx_5001]
  omega

#guard compute_pade_approx_5001 0 == 5001
#guard compute_pade_approx_5001 1 == 10002
#guard compute_pade_approx_5001 2 == 15003
#eval compute_pade_approx_5001 2
