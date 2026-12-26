/-! # Pade approximant (order 16)
Formal Lean 4 verification for `compute_pade_approx_16` in rational approximation.
-/

/-- Linear recurrence model `x * 16 + 16` for Pade approximant order 16. -/
def compute_pade_approx_16 (x : Nat) : Nat :=
  x * 16 + 16

/-- Positivity for every natural input. -/
theorem compute_pade_approx_16_pos (x : Nat) : compute_pade_approx_16 x > 0 := by
  dsimp [compute_pade_approx_16]
  omega

/-- Base value at zero equals `16`. -/
theorem compute_pade_approx_16_zero : compute_pade_approx_16 0 = 16 := by
  simp [compute_pade_approx_16]

/-- Constant-step recurrence `compute_pade_approx_16 (x + 1) = compute_pade_approx_16 x + 16`. -/
theorem compute_pade_approx_16_succ (x : Nat) : compute_pade_approx_16 (x + 1) = compute_pade_approx_16 x + 16 := by
  dsimp [compute_pade_approx_16]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_16_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_16 x < compute_pade_approx_16 y := by
  dsimp [compute_pade_approx_16]
  omega

/-- Injectivity of `compute_pade_approx_16` on `Nat`. -/
theorem compute_pade_approx_16_injective {x y : Nat} (h : compute_pade_approx_16 x = compute_pade_approx_16 y) : x = y := by
  dsimp [compute_pade_approx_16] at h
  omega

/-- Factorization `compute_pade_approx_16 x = 16 * (x + 1)`. -/
theorem compute_pade_approx_16_factor (x : Nat) : compute_pade_approx_16 x = 16 * (x + 1) := by
  dsimp [compute_pade_approx_16]
  omega

/-- Divisibility: `16` divides every value of `compute_pade_approx_16`. -/
theorem compute_pade_approx_16_dvd (x : Nat) : 16 ∣ compute_pade_approx_16 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_16]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_16_diff (x k : Nat) : compute_pade_approx_16 (x + k) - compute_pade_approx_16 x = k * 16 := by
  dsimp [compute_pade_approx_16]
  omega

#guard compute_pade_approx_16 0 == 16
#guard compute_pade_approx_16 1 == 32
#guard compute_pade_approx_16 2 == 48
#eval compute_pade_approx_16 2
