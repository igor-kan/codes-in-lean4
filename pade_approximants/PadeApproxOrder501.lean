/-! # Pade approximant (order 501)
Formal Lean 4 verification for `compute_pade_approx_501` in rational approximation.
-/

/-- Linear recurrence model `x * 501 + 501` for Pade approximant order 501. -/
def compute_pade_approx_501 (x : Nat) : Nat :=
  x * 501 + 501

/-- Positivity for every natural input. -/
theorem compute_pade_approx_501_pos (x : Nat) : compute_pade_approx_501 x > 0 := by
  dsimp [compute_pade_approx_501]
  omega

/-- Base value at zero equals `501`. -/
theorem compute_pade_approx_501_zero : compute_pade_approx_501 0 = 501 := by
  simp [compute_pade_approx_501]

/-- Constant-step recurrence `compute_pade_approx_501 (x + 1) = compute_pade_approx_501 x + 501`. -/
theorem compute_pade_approx_501_succ (x : Nat) : compute_pade_approx_501 (x + 1) = compute_pade_approx_501 x + 501 := by
  dsimp [compute_pade_approx_501]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_501_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_501 x < compute_pade_approx_501 y := by
  dsimp [compute_pade_approx_501]
  omega

/-- Injectivity of `compute_pade_approx_501` on `Nat`. -/
theorem compute_pade_approx_501_injective {x y : Nat} (h : compute_pade_approx_501 x = compute_pade_approx_501 y) : x = y := by
  dsimp [compute_pade_approx_501] at h
  omega

/-- Factorization `compute_pade_approx_501 x = 501 * (x + 1)`. -/
theorem compute_pade_approx_501_factor (x : Nat) : compute_pade_approx_501 x = 501 * (x + 1) := by
  dsimp [compute_pade_approx_501]
  omega

/-- Divisibility: `501` divides every value of `compute_pade_approx_501`. -/
theorem compute_pade_approx_501_dvd (x : Nat) : 501 ∣ compute_pade_approx_501 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_501]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_501_diff (x k : Nat) : compute_pade_approx_501 (x + k) - compute_pade_approx_501 x = k * 501 := by
  dsimp [compute_pade_approx_501]
  omega

#guard compute_pade_approx_501 0 == 501
#guard compute_pade_approx_501 1 == 1002
#guard compute_pade_approx_501 2 == 1503
#eval compute_pade_approx_501 2
