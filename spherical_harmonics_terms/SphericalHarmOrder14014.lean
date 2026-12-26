/-! # spherical harmonic radial component (order 14014)
Formal Lean 4 verification for `compute_spherical_harm_14014` in angular expansion.
-/

/-- Linear recurrence model `x * 14014 + 14014` for spherical harmonic radial component order 14014. -/
def compute_spherical_harm_14014 (x : Nat) : Nat :=
  x * 14014 + 14014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_14014_pos (x : Nat) : compute_spherical_harm_14014 x > 0 := by
  dsimp [compute_spherical_harm_14014]
  omega

/-- Base value at zero equals `14014`. -/
theorem compute_spherical_harm_14014_zero : compute_spherical_harm_14014 0 = 14014 := by
  simp [compute_spherical_harm_14014]

/-- Constant-step recurrence `compute_spherical_harm_14014 (x + 1) = compute_spherical_harm_14014 x + 14014`. -/
theorem compute_spherical_harm_14014_succ (x : Nat) : compute_spherical_harm_14014 (x + 1) = compute_spherical_harm_14014 x + 14014 := by
  dsimp [compute_spherical_harm_14014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_14014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_14014 x < compute_spherical_harm_14014 y := by
  dsimp [compute_spherical_harm_14014]
  omega

/-- Injectivity of `compute_spherical_harm_14014` on `Nat`. -/
theorem compute_spherical_harm_14014_injective {x y : Nat} (h : compute_spherical_harm_14014 x = compute_spherical_harm_14014 y) : x = y := by
  dsimp [compute_spherical_harm_14014] at h
  omega

/-- Factorization `compute_spherical_harm_14014 x = 14014 * (x + 1)`. -/
theorem compute_spherical_harm_14014_factor (x : Nat) : compute_spherical_harm_14014 x = 14014 * (x + 1) := by
  dsimp [compute_spherical_harm_14014]
  omega

/-- Divisibility: `14014` divides every value of `compute_spherical_harm_14014`. -/
theorem compute_spherical_harm_14014_dvd (x : Nat) : 14014 ∣ compute_spherical_harm_14014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_14014]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_14014_diff (x k : Nat) : compute_spherical_harm_14014 (x + k) - compute_spherical_harm_14014 x = k * 14014 := by
  dsimp [compute_spherical_harm_14014]
  omega

#guard compute_spherical_harm_14014 0 == 14014
#guard compute_spherical_harm_14014 1 == 28028
#guard compute_spherical_harm_14014 2 == 42042
#eval compute_spherical_harm_14014 2
