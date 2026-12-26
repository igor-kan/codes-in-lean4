/-! # spherical harmonic radial component (order 8014)
Formal Lean 4 verification for `compute_spherical_harm_8014` in angular expansion.
-/

/-- Linear recurrence model `x * 8014 + 8014` for spherical harmonic radial component order 8014. -/
def compute_spherical_harm_8014 (x : Nat) : Nat :=
  x * 8014 + 8014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_8014_pos (x : Nat) : compute_spherical_harm_8014 x > 0 := by
  dsimp [compute_spherical_harm_8014]
  omega

/-- Base value at zero equals `8014`. -/
theorem compute_spherical_harm_8014_zero : compute_spherical_harm_8014 0 = 8014 := by
  simp [compute_spherical_harm_8014]

/-- Constant-step recurrence `compute_spherical_harm_8014 (x + 1) = compute_spherical_harm_8014 x + 8014`. -/
theorem compute_spherical_harm_8014_succ (x : Nat) : compute_spherical_harm_8014 (x + 1) = compute_spherical_harm_8014 x + 8014 := by
  dsimp [compute_spherical_harm_8014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_8014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_8014 x < compute_spherical_harm_8014 y := by
  dsimp [compute_spherical_harm_8014]
  omega

/-- Injectivity of `compute_spherical_harm_8014` on `Nat`. -/
theorem compute_spherical_harm_8014_injective {x y : Nat} (h : compute_spherical_harm_8014 x = compute_spherical_harm_8014 y) : x = y := by
  dsimp [compute_spherical_harm_8014] at h
  omega

/-- Factorization `compute_spherical_harm_8014 x = 8014 * (x + 1)`. -/
theorem compute_spherical_harm_8014_factor (x : Nat) : compute_spherical_harm_8014 x = 8014 * (x + 1) := by
  dsimp [compute_spherical_harm_8014]
  omega

/-- Divisibility: `8014` divides every value of `compute_spherical_harm_8014`. -/
theorem compute_spherical_harm_8014_dvd (x : Nat) : 8014 ∣ compute_spherical_harm_8014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_8014]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_8014_diff (x k : Nat) : compute_spherical_harm_8014 (x + k) - compute_spherical_harm_8014 x = k * 8014 := by
  dsimp [compute_spherical_harm_8014]
  omega

#guard compute_spherical_harm_8014 0 == 8014
#guard compute_spherical_harm_8014 1 == 16028
#guard compute_spherical_harm_8014 2 == 24042
#eval compute_spherical_harm_8014 2
