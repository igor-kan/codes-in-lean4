/-! # Pade approximant (order 14011)
Formal Lean 4 verification for `compute_pade_approx_14011` in rational approximation.
-/

/-- Linear recurrence model `x * 14011 + 14011` for Pade approximant order 14011. -/
def compute_pade_approx_14011 (x : Nat) : Nat :=
  x * 14011 + 14011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_14011_pos (x : Nat) : compute_pade_approx_14011 x > 0 := by
  dsimp [compute_pade_approx_14011]
  omega

/-- Base value at zero equals `14011`. -/
theorem compute_pade_approx_14011_zero : compute_pade_approx_14011 0 = 14011 := by
  simp [compute_pade_approx_14011]

/-- Constant-step recurrence `compute_pade_approx_14011 (x + 1) = compute_pade_approx_14011 x + 14011`. -/
theorem compute_pade_approx_14011_succ (x : Nat) : compute_pade_approx_14011 (x + 1) = compute_pade_approx_14011 x + 14011 := by
  dsimp [compute_pade_approx_14011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_14011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_14011 x < compute_pade_approx_14011 y := by
  dsimp [compute_pade_approx_14011]
  omega

/-- Injectivity of `compute_pade_approx_14011` on `Nat`. -/
theorem compute_pade_approx_14011_injective {x y : Nat} (h : compute_pade_approx_14011 x = compute_pade_approx_14011 y) : x = y := by
  dsimp [compute_pade_approx_14011] at h
  omega

/-- Factorization `compute_pade_approx_14011 x = 14011 * (x + 1)`. -/
theorem compute_pade_approx_14011_factor (x : Nat) : compute_pade_approx_14011 x = 14011 * (x + 1) := by
  dsimp [compute_pade_approx_14011]
  omega

/-- Divisibility: `14011` divides every value of `compute_pade_approx_14011`. -/
theorem compute_pade_approx_14011_dvd (x : Nat) : 14011 ∣ compute_pade_approx_14011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_14011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_14011_diff (x k : Nat) : compute_pade_approx_14011 (x + k) - compute_pade_approx_14011 x = k * 14011 := by
  dsimp [compute_pade_approx_14011]
  omega

#guard compute_pade_approx_14011 0 == 14011
#guard compute_pade_approx_14011 1 == 28022
#guard compute_pade_approx_14011 2 == 42033
#eval compute_pade_approx_14011 2
