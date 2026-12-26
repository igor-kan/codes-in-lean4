/-! # Pade approximant (order 9006)
Formal Lean 4 verification for `compute_pade_approx_9006` in rational approximation.
-/

/-- Linear recurrence model `x * 9006 + 9006` for Pade approximant order 9006. -/
def compute_pade_approx_9006 (x : Nat) : Nat :=
  x * 9006 + 9006

/-- Positivity for every natural input. -/
theorem compute_pade_approx_9006_pos (x : Nat) : compute_pade_approx_9006 x > 0 := by
  dsimp [compute_pade_approx_9006]
  omega

/-- Base value at zero equals `9006`. -/
theorem compute_pade_approx_9006_zero : compute_pade_approx_9006 0 = 9006 := by
  simp [compute_pade_approx_9006]

/-- Constant-step recurrence `compute_pade_approx_9006 (x + 1) = compute_pade_approx_9006 x + 9006`. -/
theorem compute_pade_approx_9006_succ (x : Nat) : compute_pade_approx_9006 (x + 1) = compute_pade_approx_9006 x + 9006 := by
  dsimp [compute_pade_approx_9006]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_9006_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_9006 x < compute_pade_approx_9006 y := by
  dsimp [compute_pade_approx_9006]
  omega

/-- Injectivity of `compute_pade_approx_9006` on `Nat`. -/
theorem compute_pade_approx_9006_injective {x y : Nat} (h : compute_pade_approx_9006 x = compute_pade_approx_9006 y) : x = y := by
  dsimp [compute_pade_approx_9006] at h
  omega

/-- Factorization `compute_pade_approx_9006 x = 9006 * (x + 1)`. -/
theorem compute_pade_approx_9006_factor (x : Nat) : compute_pade_approx_9006 x = 9006 * (x + 1) := by
  dsimp [compute_pade_approx_9006]
  omega

/-- Divisibility: `9006` divides every value of `compute_pade_approx_9006`. -/
theorem compute_pade_approx_9006_dvd (x : Nat) : 9006 ∣ compute_pade_approx_9006 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_9006]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_9006_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_9006 x ≤ compute_pade_approx_9006 y := by
  dsimp [compute_pade_approx_9006]
  omega

#guard compute_pade_approx_9006 0 == 9006
#guard compute_pade_approx_9006 1 == 18012
#guard compute_pade_approx_9006 2 == 27018
#eval compute_pade_approx_9006 2
