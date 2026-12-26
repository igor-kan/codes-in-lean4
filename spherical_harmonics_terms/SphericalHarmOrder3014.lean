/-! # spherical harmonic radial component (order 3014)
Formal Lean 4 verification for `compute_spherical_harm_3014` in angular expansion.
-/

/-- Linear recurrence model `x * 3014 + 3014` for spherical harmonic radial component order 3014. -/
def compute_spherical_harm_3014 (x : Nat) : Nat :=
  x * 3014 + 3014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_3014_pos (x : Nat) : compute_spherical_harm_3014 x > 0 := by
  dsimp [compute_spherical_harm_3014]
  omega

/-- Base value at zero equals `3014`. -/
theorem compute_spherical_harm_3014_zero : compute_spherical_harm_3014 0 = 3014 := by
  simp [compute_spherical_harm_3014]

/-- Constant-step recurrence `compute_spherical_harm_3014 (x + 1) = compute_spherical_harm_3014 x + 3014`. -/
theorem compute_spherical_harm_3014_succ (x : Nat) : compute_spherical_harm_3014 (x + 1) = compute_spherical_harm_3014 x + 3014 := by
  dsimp [compute_spherical_harm_3014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_3014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_3014 x < compute_spherical_harm_3014 y := by
  dsimp [compute_spherical_harm_3014]
  omega

/-- Injectivity of `compute_spherical_harm_3014` on `Nat`. -/
theorem compute_spherical_harm_3014_injective {x y : Nat} (h : compute_spherical_harm_3014 x = compute_spherical_harm_3014 y) : x = y := by
  dsimp [compute_spherical_harm_3014] at h
  omega

/-- Factorization `compute_spherical_harm_3014 x = 3014 * (x + 1)`. -/
theorem compute_spherical_harm_3014_factor (x : Nat) : compute_spherical_harm_3014 x = 3014 * (x + 1) := by
  dsimp [compute_spherical_harm_3014]
  omega

/-- Divisibility: `3014` divides every value of `compute_spherical_harm_3014`. -/
theorem compute_spherical_harm_3014_dvd (x : Nat) : 3014 ∣ compute_spherical_harm_3014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_3014]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_3014_diff (x k : Nat) : compute_spherical_harm_3014 (x + k) - compute_spherical_harm_3014 x = k * 3014 := by
  dsimp [compute_spherical_harm_3014]
  omega

#guard compute_spherical_harm_3014 0 == 3014
#guard compute_spherical_harm_3014 1 == 6028
#guard compute_spherical_harm_3014 2 == 9042
#eval compute_spherical_harm_3014 2
