/-! # spherical harmonic radial component (order 2014)
Formal Lean 4 verification for `compute_spherical_harm_2014` in angular expansion.
-/

/-- Linear recurrence model `x * 2014 + 2014` for spherical harmonic radial component order 2014. -/
def compute_spherical_harm_2014 (x : Nat) : Nat :=
  x * 2014 + 2014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_2014_pos (x : Nat) : compute_spherical_harm_2014 x > 0 := by
  dsimp [compute_spherical_harm_2014]
  omega

/-- Base value at zero equals `2014`. -/
theorem compute_spherical_harm_2014_zero : compute_spherical_harm_2014 0 = 2014 := by
  simp [compute_spherical_harm_2014]

/-- Constant-step recurrence `compute_spherical_harm_2014 (x + 1) = compute_spherical_harm_2014 x + 2014`. -/
theorem compute_spherical_harm_2014_succ (x : Nat) : compute_spherical_harm_2014 (x + 1) = compute_spherical_harm_2014 x + 2014 := by
  dsimp [compute_spherical_harm_2014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_2014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_2014 x < compute_spherical_harm_2014 y := by
  dsimp [compute_spherical_harm_2014]
  omega

/-- Injectivity of `compute_spherical_harm_2014` on `Nat`. -/
theorem compute_spherical_harm_2014_injective {x y : Nat} (h : compute_spherical_harm_2014 x = compute_spherical_harm_2014 y) : x = y := by
  dsimp [compute_spherical_harm_2014] at h
  omega

/-- Factorization `compute_spherical_harm_2014 x = 2014 * (x + 1)`. -/
theorem compute_spherical_harm_2014_factor (x : Nat) : compute_spherical_harm_2014 x = 2014 * (x + 1) := by
  dsimp [compute_spherical_harm_2014]
  omega

/-- Divisibility: `2014` divides every value of `compute_spherical_harm_2014`. -/
theorem compute_spherical_harm_2014_dvd (x : Nat) : 2014 ∣ compute_spherical_harm_2014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_2014]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_2014_diff (x k : Nat) : compute_spherical_harm_2014 (x + k) - compute_spherical_harm_2014 x = k * 2014 := by
  dsimp [compute_spherical_harm_2014]
  omega

#guard compute_spherical_harm_2014 0 == 2014
#guard compute_spherical_harm_2014 1 == 4028
#guard compute_spherical_harm_2014 2 == 6042
#eval compute_spherical_harm_2014 2
