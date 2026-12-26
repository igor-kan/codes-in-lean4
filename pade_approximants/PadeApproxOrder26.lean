/-! # Pade approximant (order 26)
Formal Lean 4 verification for `compute_pade_approx_26` in rational approximation.
-/

/-- Linear recurrence model `x * 26 + 26` for Pade approximant order 26. -/
def compute_pade_approx_26 (x : Nat) : Nat :=
  x * 26 + 26

/-- Positivity for every natural input. -/
theorem compute_pade_approx_26_pos (x : Nat) : compute_pade_approx_26 x > 0 := by
  dsimp [compute_pade_approx_26]
  omega

/-- Base value at zero equals `26`. -/
theorem compute_pade_approx_26_zero : compute_pade_approx_26 0 = 26 := by
  simp [compute_pade_approx_26]

/-- Constant-step recurrence `compute_pade_approx_26 (x + 1) = compute_pade_approx_26 x + 26`. -/
theorem compute_pade_approx_26_succ (x : Nat) : compute_pade_approx_26 (x + 1) = compute_pade_approx_26 x + 26 := by
  dsimp [compute_pade_approx_26]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_26_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_26 x < compute_pade_approx_26 y := by
  dsimp [compute_pade_approx_26]
  omega

/-- Injectivity of `compute_pade_approx_26` on `Nat`. -/
theorem compute_pade_approx_26_injective {x y : Nat} (h : compute_pade_approx_26 x = compute_pade_approx_26 y) : x = y := by
  dsimp [compute_pade_approx_26] at h
  omega

/-- Factorization `compute_pade_approx_26 x = 26 * (x + 1)`. -/
theorem compute_pade_approx_26_factor (x : Nat) : compute_pade_approx_26 x = 26 * (x + 1) := by
  dsimp [compute_pade_approx_26]
  omega

/-- Divisibility: `26` divides every value of `compute_pade_approx_26`. -/
theorem compute_pade_approx_26_dvd (x : Nat) : 26 ∣ compute_pade_approx_26 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_26]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_26_diff (x k : Nat) : compute_pade_approx_26 (x + k) - compute_pade_approx_26 x = k * 26 := by
  dsimp [compute_pade_approx_26]
  omega

#guard compute_pade_approx_26 0 == 26
#guard compute_pade_approx_26 1 == 52
#guard compute_pade_approx_26 2 == 78
#eval compute_pade_approx_26 2
