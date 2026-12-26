/-! # Pade approximant (order 36)
Formal Lean 4 verification for `compute_pade_approx_36` in rational approximation.
-/

/-- Linear recurrence model `x * 36 + 36` for Pade approximant order 36. -/
def compute_pade_approx_36 (x : Nat) : Nat :=
  x * 36 + 36

/-- Positivity for every natural input. -/
theorem compute_pade_approx_36_pos (x : Nat) : compute_pade_approx_36 x > 0 := by
  dsimp [compute_pade_approx_36]
  omega

/-- Base value at zero equals `36`. -/
theorem compute_pade_approx_36_zero : compute_pade_approx_36 0 = 36 := by
  simp [compute_pade_approx_36]

/-- Constant-step recurrence `compute_pade_approx_36 (x + 1) = compute_pade_approx_36 x + 36`. -/
theorem compute_pade_approx_36_succ (x : Nat) : compute_pade_approx_36 (x + 1) = compute_pade_approx_36 x + 36 := by
  dsimp [compute_pade_approx_36]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_36_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_36 x < compute_pade_approx_36 y := by
  dsimp [compute_pade_approx_36]
  omega

/-- Injectivity of `compute_pade_approx_36` on `Nat`. -/
theorem compute_pade_approx_36_injective {x y : Nat} (h : compute_pade_approx_36 x = compute_pade_approx_36 y) : x = y := by
  dsimp [compute_pade_approx_36] at h
  omega

/-- Factorization `compute_pade_approx_36 x = 36 * (x + 1)`. -/
theorem compute_pade_approx_36_factor (x : Nat) : compute_pade_approx_36 x = 36 * (x + 1) := by
  dsimp [compute_pade_approx_36]
  omega

/-- Divisibility: `36` divides every value of `compute_pade_approx_36`. -/
theorem compute_pade_approx_36_dvd (x : Nat) : 36 ∣ compute_pade_approx_36 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_36]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_36_diff (x k : Nat) : compute_pade_approx_36 (x + k) - compute_pade_approx_36 x = k * 36 := by
  dsimp [compute_pade_approx_36]
  omega

#guard compute_pade_approx_36 0 == 36
#guard compute_pade_approx_36 1 == 72
#guard compute_pade_approx_36 2 == 108
#eval compute_pade_approx_36 2
