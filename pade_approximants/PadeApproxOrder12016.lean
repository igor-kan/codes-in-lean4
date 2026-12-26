/-! # Pade approximant (order 12016)
Formal Lean 4 verification for `compute_pade_approx_12016` in rational approximation.
-/

/-- Linear recurrence model `x * 12016 + 12016` for Pade approximant order 12016. -/
def compute_pade_approx_12016 (x : Nat) : Nat :=
  x * 12016 + 12016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_12016_pos (x : Nat) : compute_pade_approx_12016 x > 0 := by
  dsimp [compute_pade_approx_12016]
  omega

/-- Base value at zero equals `12016`. -/
theorem compute_pade_approx_12016_zero : compute_pade_approx_12016 0 = 12016 := by
  simp [compute_pade_approx_12016]

/-- Constant-step recurrence `compute_pade_approx_12016 (x + 1) = compute_pade_approx_12016 x + 12016`. -/
theorem compute_pade_approx_12016_succ (x : Nat) : compute_pade_approx_12016 (x + 1) = compute_pade_approx_12016 x + 12016 := by
  dsimp [compute_pade_approx_12016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_12016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_12016 x < compute_pade_approx_12016 y := by
  dsimp [compute_pade_approx_12016]
  omega

/-- Injectivity of `compute_pade_approx_12016` on `Nat`. -/
theorem compute_pade_approx_12016_injective {x y : Nat} (h : compute_pade_approx_12016 x = compute_pade_approx_12016 y) : x = y := by
  dsimp [compute_pade_approx_12016] at h
  omega

/-- Factorization `compute_pade_approx_12016 x = 12016 * (x + 1)`. -/
theorem compute_pade_approx_12016_factor (x : Nat) : compute_pade_approx_12016 x = 12016 * (x + 1) := by
  dsimp [compute_pade_approx_12016]
  omega

/-- Divisibility: `12016` divides every value of `compute_pade_approx_12016`. -/
theorem compute_pade_approx_12016_dvd (x : Nat) : 12016 ∣ compute_pade_approx_12016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_12016]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_12016_diff (x k : Nat) : compute_pade_approx_12016 (x + k) - compute_pade_approx_12016 x = k * 12016 := by
  dsimp [compute_pade_approx_12016]
  omega

#guard compute_pade_approx_12016 0 == 12016
#guard compute_pade_approx_12016 1 == 24032
#guard compute_pade_approx_12016 2 == 36048
#eval compute_pade_approx_12016 2
