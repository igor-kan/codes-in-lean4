/-! # Pade approximant (order 5021)
Formal Lean 4 verification for `compute_pade_approx_5021` in rational approximation.
-/

/-- Linear recurrence model `x * 5021 + 5021` for Pade approximant order 5021. -/
def compute_pade_approx_5021 (x : Nat) : Nat :=
  x * 5021 + 5021

/-- Positivity for every natural input. -/
theorem compute_pade_approx_5021_pos (x : Nat) : compute_pade_approx_5021 x > 0 := by
  dsimp [compute_pade_approx_5021]
  omega

/-- Base value at zero equals `5021`. -/
theorem compute_pade_approx_5021_zero : compute_pade_approx_5021 0 = 5021 := by
  simp [compute_pade_approx_5021]

/-- Constant-step recurrence `compute_pade_approx_5021 (x + 1) = compute_pade_approx_5021 x + 5021`. -/
theorem compute_pade_approx_5021_succ (x : Nat) : compute_pade_approx_5021 (x + 1) = compute_pade_approx_5021 x + 5021 := by
  dsimp [compute_pade_approx_5021]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_5021_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_5021 x < compute_pade_approx_5021 y := by
  dsimp [compute_pade_approx_5021]
  omega

/-- Injectivity of `compute_pade_approx_5021` on `Nat`. -/
theorem compute_pade_approx_5021_injective {x y : Nat} (h : compute_pade_approx_5021 x = compute_pade_approx_5021 y) : x = y := by
  dsimp [compute_pade_approx_5021] at h
  omega

/-- Factorization `compute_pade_approx_5021 x = 5021 * (x + 1)`. -/
theorem compute_pade_approx_5021_factor (x : Nat) : compute_pade_approx_5021 x = 5021 * (x + 1) := by
  dsimp [compute_pade_approx_5021]
  omega

/-- Divisibility: `5021` divides every value of `compute_pade_approx_5021`. -/
theorem compute_pade_approx_5021_dvd (x : Nat) : 5021 ∣ compute_pade_approx_5021 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_5021]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_5021_diff (x k : Nat) : compute_pade_approx_5021 (x + k) - compute_pade_approx_5021 x = k * 5021 := by
  dsimp [compute_pade_approx_5021]
  omega

#guard compute_pade_approx_5021 0 == 5021
#guard compute_pade_approx_5021 1 == 10042
#guard compute_pade_approx_5021 2 == 15063
#eval compute_pade_approx_5021 2
