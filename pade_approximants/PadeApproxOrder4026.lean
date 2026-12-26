/-! # Pade approximant (order 4026)
Formal Lean 4 verification for `compute_pade_approx_4026` in rational approximation.
-/

/-- Linear recurrence model `x * 4026 + 4026` for Pade approximant order 4026. -/
def compute_pade_approx_4026 (x : Nat) : Nat :=
  x * 4026 + 4026

/-- Positivity for every natural input. -/
theorem compute_pade_approx_4026_pos (x : Nat) : compute_pade_approx_4026 x > 0 := by
  dsimp [compute_pade_approx_4026]
  omega

/-- Base value at zero equals `4026`. -/
theorem compute_pade_approx_4026_zero : compute_pade_approx_4026 0 = 4026 := by
  simp [compute_pade_approx_4026]

/-- Constant-step recurrence `compute_pade_approx_4026 (x + 1) = compute_pade_approx_4026 x + 4026`. -/
theorem compute_pade_approx_4026_succ (x : Nat) : compute_pade_approx_4026 (x + 1) = compute_pade_approx_4026 x + 4026 := by
  dsimp [compute_pade_approx_4026]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_4026_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_4026 x < compute_pade_approx_4026 y := by
  dsimp [compute_pade_approx_4026]
  omega

/-- Injectivity of `compute_pade_approx_4026` on `Nat`. -/
theorem compute_pade_approx_4026_injective {x y : Nat} (h : compute_pade_approx_4026 x = compute_pade_approx_4026 y) : x = y := by
  dsimp [compute_pade_approx_4026] at h
  omega

/-- Factorization `compute_pade_approx_4026 x = 4026 * (x + 1)`. -/
theorem compute_pade_approx_4026_factor (x : Nat) : compute_pade_approx_4026 x = 4026 * (x + 1) := by
  dsimp [compute_pade_approx_4026]
  omega

/-- Divisibility: `4026` divides every value of `compute_pade_approx_4026`. -/
theorem compute_pade_approx_4026_dvd (x : Nat) : 4026 ∣ compute_pade_approx_4026 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_4026]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_4026_diff (x k : Nat) : compute_pade_approx_4026 (x + k) - compute_pade_approx_4026 x = k * 4026 := by
  dsimp [compute_pade_approx_4026]
  omega

#guard compute_pade_approx_4026 0 == 4026
#guard compute_pade_approx_4026 1 == 8052
#guard compute_pade_approx_4026 2 == 12078
#eval compute_pade_approx_4026 2
