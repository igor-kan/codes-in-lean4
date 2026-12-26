/-! # Pade approximant (order 10001)
Formal Lean 4 verification for `compute_pade_approx_10001` in rational approximation.
-/

/-- Linear recurrence model `x * 10001 + 10001` for Pade approximant order 10001. -/
def compute_pade_approx_10001 (x : Nat) : Nat :=
  x * 10001 + 10001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_10001_pos (x : Nat) : compute_pade_approx_10001 x > 0 := by
  dsimp [compute_pade_approx_10001]
  omega

/-- Base value at zero equals `10001`. -/
theorem compute_pade_approx_10001_zero : compute_pade_approx_10001 0 = 10001 := by
  simp [compute_pade_approx_10001]

/-- Constant-step recurrence `compute_pade_approx_10001 (x + 1) = compute_pade_approx_10001 x + 10001`. -/
theorem compute_pade_approx_10001_succ (x : Nat) : compute_pade_approx_10001 (x + 1) = compute_pade_approx_10001 x + 10001 := by
  dsimp [compute_pade_approx_10001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_10001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_10001 x < compute_pade_approx_10001 y := by
  dsimp [compute_pade_approx_10001]
  omega

/-- Injectivity of `compute_pade_approx_10001` on `Nat`. -/
theorem compute_pade_approx_10001_injective {x y : Nat} (h : compute_pade_approx_10001 x = compute_pade_approx_10001 y) : x = y := by
  dsimp [compute_pade_approx_10001] at h
  omega

/-- Factorization `compute_pade_approx_10001 x = 10001 * (x + 1)`. -/
theorem compute_pade_approx_10001_factor (x : Nat) : compute_pade_approx_10001 x = 10001 * (x + 1) := by
  dsimp [compute_pade_approx_10001]
  omega

/-- Divisibility: `10001` divides every value of `compute_pade_approx_10001`. -/
theorem compute_pade_approx_10001_dvd (x : Nat) : 10001 ∣ compute_pade_approx_10001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_10001]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_10001_diff (x k : Nat) : compute_pade_approx_10001 (x + k) - compute_pade_approx_10001 x = k * 10001 := by
  dsimp [compute_pade_approx_10001]
  omega

#guard compute_pade_approx_10001 0 == 10001
#guard compute_pade_approx_10001 1 == 20002
#guard compute_pade_approx_10001 2 == 30003
#eval compute_pade_approx_10001 2
