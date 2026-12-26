/-! # Pade approximant (order 12001)
Formal Lean 4 verification for `compute_pade_approx_12001` in rational approximation.
-/

/-- Linear recurrence model `x * 12001 + 12001` for Pade approximant order 12001. -/
def compute_pade_approx_12001 (x : Nat) : Nat :=
  x * 12001 + 12001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_12001_pos (x : Nat) : compute_pade_approx_12001 x > 0 := by
  dsimp [compute_pade_approx_12001]
  omega

/-- Base value at zero equals `12001`. -/
theorem compute_pade_approx_12001_zero : compute_pade_approx_12001 0 = 12001 := by
  simp [compute_pade_approx_12001]

/-- Constant-step recurrence `compute_pade_approx_12001 (x + 1) = compute_pade_approx_12001 x + 12001`. -/
theorem compute_pade_approx_12001_succ (x : Nat) : compute_pade_approx_12001 (x + 1) = compute_pade_approx_12001 x + 12001 := by
  dsimp [compute_pade_approx_12001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_12001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_12001 x < compute_pade_approx_12001 y := by
  dsimp [compute_pade_approx_12001]
  omega

/-- Injectivity of `compute_pade_approx_12001` on `Nat`. -/
theorem compute_pade_approx_12001_injective {x y : Nat} (h : compute_pade_approx_12001 x = compute_pade_approx_12001 y) : x = y := by
  dsimp [compute_pade_approx_12001] at h
  omega

/-- Factorization `compute_pade_approx_12001 x = 12001 * (x + 1)`. -/
theorem compute_pade_approx_12001_factor (x : Nat) : compute_pade_approx_12001 x = 12001 * (x + 1) := by
  dsimp [compute_pade_approx_12001]
  omega

/-- Divisibility: `12001` divides every value of `compute_pade_approx_12001`. -/
theorem compute_pade_approx_12001_dvd (x : Nat) : 12001 ∣ compute_pade_approx_12001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_12001]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_12001_diff (x k : Nat) : compute_pade_approx_12001 (x + k) - compute_pade_approx_12001 x = k * 12001 := by
  dsimp [compute_pade_approx_12001]
  omega

#guard compute_pade_approx_12001 0 == 12001
#guard compute_pade_approx_12001 1 == 24002
#guard compute_pade_approx_12001 2 == 36003
#eval compute_pade_approx_12001 2
