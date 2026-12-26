/-! # Pade approximant (order 9001)
Formal Lean 4 verification for `compute_pade_approx_9001` in rational approximation.
-/

/-- Linear recurrence model `x * 9001 + 9001` for Pade approximant order 9001. -/
def compute_pade_approx_9001 (x : Nat) : Nat :=
  x * 9001 + 9001

/-- Positivity for every natural input. -/
theorem compute_pade_approx_9001_pos (x : Nat) : compute_pade_approx_9001 x > 0 := by
  dsimp [compute_pade_approx_9001]
  omega

/-- Base value at zero equals `9001`. -/
theorem compute_pade_approx_9001_zero : compute_pade_approx_9001 0 = 9001 := by
  simp [compute_pade_approx_9001]

/-- Constant-step recurrence `compute_pade_approx_9001 (x + 1) = compute_pade_approx_9001 x + 9001`. -/
theorem compute_pade_approx_9001_succ (x : Nat) : compute_pade_approx_9001 (x + 1) = compute_pade_approx_9001 x + 9001 := by
  dsimp [compute_pade_approx_9001]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_9001_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_9001 x < compute_pade_approx_9001 y := by
  dsimp [compute_pade_approx_9001]
  omega

/-- Injectivity of `compute_pade_approx_9001` on `Nat`. -/
theorem compute_pade_approx_9001_injective {x y : Nat} (h : compute_pade_approx_9001 x = compute_pade_approx_9001 y) : x = y := by
  dsimp [compute_pade_approx_9001] at h
  omega

/-- Factorization `compute_pade_approx_9001 x = 9001 * (x + 1)`. -/
theorem compute_pade_approx_9001_factor (x : Nat) : compute_pade_approx_9001 x = 9001 * (x + 1) := by
  dsimp [compute_pade_approx_9001]
  omega

/-- Divisibility: `9001` divides every value of `compute_pade_approx_9001`. -/
theorem compute_pade_approx_9001_dvd (x : Nat) : 9001 ∣ compute_pade_approx_9001 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_9001]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_9001_diff (x k : Nat) : compute_pade_approx_9001 (x + k) - compute_pade_approx_9001 x = k * 9001 := by
  dsimp [compute_pade_approx_9001]
  omega

#guard compute_pade_approx_9001 0 == 9001
#guard compute_pade_approx_9001 1 == 18002
#guard compute_pade_approx_9001 2 == 27003
#eval compute_pade_approx_9001 2
