/-! # Pade approximant (order 4001)
Formal Lean 4 verification for `compute_pade_approx_4001` in rational approximation.
-/

/-- Linear recurrence model `x * 4001 + 4001` for Pade approximant order 4001. -/
def compute_pade_approx_4001 (x : Nat) : Nat :=
  x * 4001 + 4001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_4001_pos (x : Nat) : compute_pade_approx_4001 x > 0 := by
  dsimp [compute_pade_approx_4001]
  omega

/-- Base value at zero equals `4001`. -/
theorem compute_pade_approx_4001_zero : compute_pade_approx_4001 0 = 4001 := by
  simp [compute_pade_approx_4001]

/-- Constant-step recurrence `compute_pade_approx_4001 (x + 1) = compute_pade_approx_4001 x + 4001`. -/
theorem compute_pade_approx_4001_succ (x : Nat) : compute_pade_approx_4001 (x + 1) = compute_pade_approx_4001 x + 4001 := by
  dsimp [compute_pade_approx_4001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_4001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_4001 x < compute_pade_approx_4001 y := by
  dsimp [compute_pade_approx_4001]
  omega

/-- Injectivity of `compute_pade_approx_4001` on `Nat`. -/
theorem compute_pade_approx_4001_injective {x y : Nat} (h : compute_pade_approx_4001 x = compute_pade_approx_4001 y) : x = y := by
  dsimp [compute_pade_approx_4001] at h
  omega

/-- Factorization `compute_pade_approx_4001 x = 4001 * (x + 1)`. -/
theorem compute_pade_approx_4001_factor (x : Nat) : compute_pade_approx_4001 x = 4001 * (x + 1) := by
  dsimp [compute_pade_approx_4001]
  omega

/-- Divisibility: `4001` divides every value of `compute_pade_approx_4001`. -/
theorem compute_pade_approx_4001_dvd (x : Nat) : 4001 ∣ compute_pade_approx_4001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_4001]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_4001_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_4001 x ≤ compute_pade_approx_4001 y := by
  dsimp [compute_pade_approx_4001]
  omega

#guard compute_pade_approx_4001 0 == 4001
#guard compute_pade_approx_4001 1 == 8002
#guard compute_pade_approx_4001 2 == 12003
#eval compute_pade_approx_4001 2
