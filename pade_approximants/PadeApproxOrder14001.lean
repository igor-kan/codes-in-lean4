/-! # Pade approximant (order 14001)
Formal Lean 4 verification for `compute_pade_approx_14001` in rational approximation.
-/

/-- Linear recurrence model `x * 14001 + 14001` for Pade approximant order 14001. -/
def compute_pade_approx_14001 (x : Nat) : Nat :=
  x * 14001 + 14001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_14001_pos (x : Nat) : compute_pade_approx_14001 x > 0 := by
  dsimp [compute_pade_approx_14001]
  omega

/-- Base value at zero equals `14001`. -/
theorem compute_pade_approx_14001_zero : compute_pade_approx_14001 0 = 14001 := by
  simp [compute_pade_approx_14001]

/-- Constant-step recurrence `compute_pade_approx_14001 (x + 1) = compute_pade_approx_14001 x + 14001`. -/
theorem compute_pade_approx_14001_succ (x : Nat) : compute_pade_approx_14001 (x + 1) = compute_pade_approx_14001 x + 14001 := by
  dsimp [compute_pade_approx_14001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_14001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_14001 x < compute_pade_approx_14001 y := by
  dsimp [compute_pade_approx_14001]
  omega

/-- Injectivity of `compute_pade_approx_14001` on `Nat`. -/
theorem compute_pade_approx_14001_injective {x y : Nat} (h : compute_pade_approx_14001 x = compute_pade_approx_14001 y) : x = y := by
  dsimp [compute_pade_approx_14001] at h
  omega

/-- Factorization `compute_pade_approx_14001 x = 14001 * (x + 1)`. -/
theorem compute_pade_approx_14001_factor (x : Nat) : compute_pade_approx_14001 x = 14001 * (x + 1) := by
  dsimp [compute_pade_approx_14001]
  omega

/-- Divisibility: `14001` divides every value of `compute_pade_approx_14001`. -/
theorem compute_pade_approx_14001_dvd (x : Nat) : 14001 ∣ compute_pade_approx_14001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_14001]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_14001_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_14001 x ≤ compute_pade_approx_14001 y := by
  dsimp [compute_pade_approx_14001]
  omega

#guard compute_pade_approx_14001 0 == 14001
#guard compute_pade_approx_14001 1 == 28002
#guard compute_pade_approx_14001 2 == 42003
#eval compute_pade_approx_14001 2
