/-! # Pade approximant (order 511)
Formal Lean 4 verification for `compute_pade_approx_511` in rational approximation.
-/

/-- Linear recurrence model `x * 511 + 511` for Pade approximant order 511. -/
def compute_pade_approx_511 (x : Nat) : Nat :=
  x * 511 + 511

/-- Positivity for every natural input. -/
theorem compute_pade_approx_511_pos (x : Nat) : compute_pade_approx_511 x > 0 := by
  dsimp [compute_pade_approx_511]
  omega

/-- Base value at zero equals `511`. -/
theorem compute_pade_approx_511_zero : compute_pade_approx_511 0 = 511 := by
  simp [compute_pade_approx_511]

/-- Constant-step recurrence `compute_pade_approx_511 (x + 1) = compute_pade_approx_511 x + 511`. -/
theorem compute_pade_approx_511_succ (x : Nat) : compute_pade_approx_511 (x + 1) = compute_pade_approx_511 x + 511 := by
  dsimp [compute_pade_approx_511]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_511_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_511 x < compute_pade_approx_511 y := by
  dsimp [compute_pade_approx_511]
  omega

/-- Injectivity of `compute_pade_approx_511` on `Nat`. -/
theorem compute_pade_approx_511_injective {x y : Nat} (h : compute_pade_approx_511 x = compute_pade_approx_511 y) : x = y := by
  dsimp [compute_pade_approx_511] at h
  omega

/-- Factorization `compute_pade_approx_511 x = 511 * (x + 1)`. -/
theorem compute_pade_approx_511_factor (x : Nat) : compute_pade_approx_511 x = 511 * (x + 1) := by
  dsimp [compute_pade_approx_511]
  omega

/-- Divisibility: `511` divides every value of `compute_pade_approx_511`. -/
theorem compute_pade_approx_511_dvd (x : Nat) : 511 ∣ compute_pade_approx_511 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_511]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_511_diff (x k : Nat) : compute_pade_approx_511 (x + k) - compute_pade_approx_511 x = k * 511 := by
  dsimp [compute_pade_approx_511]
  omega

#guard compute_pade_approx_511 0 == 511
#guard compute_pade_approx_511 1 == 1022
#guard compute_pade_approx_511 2 == 1533
#eval compute_pade_approx_511 2
