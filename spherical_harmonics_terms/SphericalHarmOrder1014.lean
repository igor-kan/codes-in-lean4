/-! # spherical harmonic radial component (order 1014)
Formal Lean 4 verification for `compute_spherical_harm_1014` in angular expansion.
-/

/-- Linear recurrence model `x * 1014 + 1014` for spherical harmonic radial component order 1014. -/
def compute_spherical_harm_1014 (x : Nat) : Nat :=
  x * 1014 + 1014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_1014_pos (x : Nat) : compute_spherical_harm_1014 x > 0 := by
  dsimp [compute_spherical_harm_1014]
  omega

/-- Base value at zero equals `1014`. -/
theorem compute_spherical_harm_1014_zero : compute_spherical_harm_1014 0 = 1014 := by
  simp [compute_spherical_harm_1014]

/-- Constant-step recurrence `compute_spherical_harm_1014 (x + 1) = compute_spherical_harm_1014 x + 1014`. -/
theorem compute_spherical_harm_1014_succ (x : Nat) : compute_spherical_harm_1014 (x + 1) = compute_spherical_harm_1014 x + 1014 := by
  dsimp [compute_spherical_harm_1014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_1014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_1014 x < compute_spherical_harm_1014 y := by
  dsimp [compute_spherical_harm_1014]
  omega

/-- Injectivity of `compute_spherical_harm_1014` on `Nat`. -/
theorem compute_spherical_harm_1014_injective {x y : Nat} (h : compute_spherical_harm_1014 x = compute_spherical_harm_1014 y) : x = y := by
  dsimp [compute_spherical_harm_1014] at h
  omega

/-- Factorization `compute_spherical_harm_1014 x = 1014 * (x + 1)`. -/
theorem compute_spherical_harm_1014_factor (x : Nat) : compute_spherical_harm_1014 x = 1014 * (x + 1) := by
  dsimp [compute_spherical_harm_1014]
  omega

/-- Divisibility: `1014` divides every value of `compute_spherical_harm_1014`. -/
theorem compute_spherical_harm_1014_dvd (x : Nat) : 1014 ∣ compute_spherical_harm_1014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_1014]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_1014_diff (x k : Nat) : compute_spherical_harm_1014 (x + k) - compute_spherical_harm_1014 x = k * 1014 := by
  dsimp [compute_spherical_harm_1014]
  omega

#guard compute_spherical_harm_1014 0 == 1014
#guard compute_spherical_harm_1014 1 == 2028
#guard compute_spherical_harm_1014 2 == 3042
#eval compute_spherical_harm_1014 2
