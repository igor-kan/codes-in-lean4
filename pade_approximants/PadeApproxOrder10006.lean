/-! # Pade approximant (order 10006)
Formal Lean 4 verification for `compute_pade_approx_10006` in rational approximation.
-/

/-- Linear recurrence model `x * 10006 + 10006` for Pade approximant order 10006. -/
def compute_pade_approx_10006 (x : Nat) : Nat :=
  x * 10006 + 10006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_10006_pos (x : Nat) : compute_pade_approx_10006 x > 0 := by
  dsimp [compute_pade_approx_10006]
  omega

/-- Base value at zero equals `10006`. -/
theorem compute_pade_approx_10006_zero : compute_pade_approx_10006 0 = 10006 := by
  simp [compute_pade_approx_10006]

/-- Constant-step recurrence `compute_pade_approx_10006 (x + 1) = compute_pade_approx_10006 x + 10006`. -/
theorem compute_pade_approx_10006_succ (x : Nat) : compute_pade_approx_10006 (x + 1) = compute_pade_approx_10006 x + 10006 := by
  dsimp [compute_pade_approx_10006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_10006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_10006 x < compute_pade_approx_10006 y := by
  dsimp [compute_pade_approx_10006]
  omega

/-- Injectivity of `compute_pade_approx_10006` on `Nat`. -/
theorem compute_pade_approx_10006_injective {x y : Nat} (h : compute_pade_approx_10006 x = compute_pade_approx_10006 y) : x = y := by
  dsimp [compute_pade_approx_10006] at h
  omega

/-- Factorization `compute_pade_approx_10006 x = 10006 * (x + 1)`. -/
theorem compute_pade_approx_10006_factor (x : Nat) : compute_pade_approx_10006 x = 10006 * (x + 1) := by
  dsimp [compute_pade_approx_10006]
  omega

/-- Divisibility: `10006` divides every value of `compute_pade_approx_10006`. -/
theorem compute_pade_approx_10006_dvd (x : Nat) : 10006 ∣ compute_pade_approx_10006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_10006]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_10006_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_10006 x ≤ compute_pade_approx_10006 y := by
  dsimp [compute_pade_approx_10006]
  omega

#guard compute_pade_approx_10006 0 == 10006
#guard compute_pade_approx_10006 1 == 20012
#guard compute_pade_approx_10006 2 == 30018
#eval compute_pade_approx_10006 2
