/-! # Pade approximant (order 9016)
Formal Lean 4 verification for `compute_pade_approx_9016` in rational approximation.
-/

/-- Linear recurrence model `x * 9016 + 9016` for Pade approximant order 9016. -/
def compute_pade_approx_9016 (x : Nat) : Nat :=
  x * 9016 + 9016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_9016_pos (x : Nat) : compute_pade_approx_9016 x > 0 := by
  dsimp [compute_pade_approx_9016]
  omega

/-- Base value at zero equals `9016`. -/
theorem compute_pade_approx_9016_zero : compute_pade_approx_9016 0 = 9016 := by
  simp [compute_pade_approx_9016]

/-- Constant-step recurrence `compute_pade_approx_9016 (x + 1) = compute_pade_approx_9016 x + 9016`. -/
theorem compute_pade_approx_9016_succ (x : Nat) : compute_pade_approx_9016 (x + 1) = compute_pade_approx_9016 x + 9016 := by
  dsimp [compute_pade_approx_9016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_9016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_9016 x < compute_pade_approx_9016 y := by
  dsimp [compute_pade_approx_9016]
  omega

/-- Injectivity of `compute_pade_approx_9016` on `Nat`. -/
theorem compute_pade_approx_9016_injective {x y : Nat} (h : compute_pade_approx_9016 x = compute_pade_approx_9016 y) : x = y := by
  dsimp [compute_pade_approx_9016] at h
  omega

/-- Factorization `compute_pade_approx_9016 x = 9016 * (x + 1)`. -/
theorem compute_pade_approx_9016_factor (x : Nat) : compute_pade_approx_9016 x = 9016 * (x + 1) := by
  dsimp [compute_pade_approx_9016]
  omega

/-- Divisibility: `9016` divides every value of `compute_pade_approx_9016`. -/
theorem compute_pade_approx_9016_dvd (x : Nat) : 9016 ∣ compute_pade_approx_9016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_9016]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_9016_diff (x k : Nat) : compute_pade_approx_9016 (x + k) - compute_pade_approx_9016 x = k * 9016 := by
  dsimp [compute_pade_approx_9016]
  omega

#guard compute_pade_approx_9016 0 == 9016
#guard compute_pade_approx_9016 1 == 18032
#guard compute_pade_approx_9016 2 == 27048
#eval compute_pade_approx_9016 2
