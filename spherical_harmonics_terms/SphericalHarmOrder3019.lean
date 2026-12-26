/-! # spherical harmonic radial component (order 3019)
Formal Lean 4 verification for `compute_spherical_harm_3019` in angular expansion.
-/

/-- Linear recurrence model `x * 3019 + 3019` for spherical harmonic radial component order 3019. -/
def compute_spherical_harm_3019 (x : Nat) : Nat :=
  x * 3019 + 3019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_3019_pos (x : Nat) : compute_spherical_harm_3019 x > 0 := by
  dsimp [compute_spherical_harm_3019]
  omega

/-- Base value at zero equals `3019`. -/
theorem compute_spherical_harm_3019_zero : compute_spherical_harm_3019 0 = 3019 := by
  simp [compute_spherical_harm_3019]

/-- Constant-step recurrence `compute_spherical_harm_3019 (x + 1) = compute_spherical_harm_3019 x + 3019`. -/
theorem compute_spherical_harm_3019_succ (x : Nat) : compute_spherical_harm_3019 (x + 1) = compute_spherical_harm_3019 x + 3019 := by
  dsimp [compute_spherical_harm_3019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_3019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_3019 x < compute_spherical_harm_3019 y := by
  dsimp [compute_spherical_harm_3019]
  omega

/-- Injectivity of `compute_spherical_harm_3019` on `Nat`. -/
theorem compute_spherical_harm_3019_injective {x y : Nat} (h : compute_spherical_harm_3019 x = compute_spherical_harm_3019 y) : x = y := by
  dsimp [compute_spherical_harm_3019] at h
  omega

/-- Factorization `compute_spherical_harm_3019 x = 3019 * (x + 1)`. -/
theorem compute_spherical_harm_3019_factor (x : Nat) : compute_spherical_harm_3019 x = 3019 * (x + 1) := by
  dsimp [compute_spherical_harm_3019]
  omega

/-- Divisibility: `3019` divides every value of `compute_spherical_harm_3019`. -/
theorem compute_spherical_harm_3019_dvd (x : Nat) : 3019 ∣ compute_spherical_harm_3019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_3019]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_3019_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_3019 x ≤ compute_spherical_harm_3019 y := by
  dsimp [compute_spherical_harm_3019]
  omega

#guard compute_spherical_harm_3019 0 == 3019
#guard compute_spherical_harm_3019 1 == 6038
#guard compute_spherical_harm_3019 2 == 9057
#eval compute_spherical_harm_3019 2
