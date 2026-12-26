/-! # Pade approximant (order 7001)
Formal Lean 4 verification for `compute_pade_approx_7001` in rational approximation.
-/

/-- Linear recurrence model `x * 7001 + 7001` for Pade approximant order 7001. -/
def compute_pade_approx_7001 (x : Nat) : Nat :=
  x * 7001 + 7001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_7001_pos (x : Nat) : compute_pade_approx_7001 x > 0 := by
  dsimp [compute_pade_approx_7001]
  omega

/-- Base value at zero equals `7001`. -/
theorem compute_pade_approx_7001_zero : compute_pade_approx_7001 0 = 7001 := by
  simp [compute_pade_approx_7001]

/-- Constant-step recurrence `compute_pade_approx_7001 (x + 1) = compute_pade_approx_7001 x + 7001`. -/
theorem compute_pade_approx_7001_succ (x : Nat) : compute_pade_approx_7001 (x + 1) = compute_pade_approx_7001 x + 7001 := by
  dsimp [compute_pade_approx_7001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_7001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_7001 x < compute_pade_approx_7001 y := by
  dsimp [compute_pade_approx_7001]
  omega

/-- Injectivity of `compute_pade_approx_7001` on `Nat`. -/
theorem compute_pade_approx_7001_injective {x y : Nat} (h : compute_pade_approx_7001 x = compute_pade_approx_7001 y) : x = y := by
  dsimp [compute_pade_approx_7001] at h
  omega

/-- Factorization `compute_pade_approx_7001 x = 7001 * (x + 1)`. -/
theorem compute_pade_approx_7001_factor (x : Nat) : compute_pade_approx_7001 x = 7001 * (x + 1) := by
  dsimp [compute_pade_approx_7001]
  omega

/-- Divisibility: `7001` divides every value of `compute_pade_approx_7001`. -/
theorem compute_pade_approx_7001_dvd (x : Nat) : 7001 ∣ compute_pade_approx_7001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_7001]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_7001_diff (x k : Nat) : compute_pade_approx_7001 (x + k) - compute_pade_approx_7001 x = k * 7001 := by
  dsimp [compute_pade_approx_7001]
  omega

#guard compute_pade_approx_7001 0 == 7001
#guard compute_pade_approx_7001 1 == 14002
#guard compute_pade_approx_7001 2 == 21003
#eval compute_pade_approx_7001 2
