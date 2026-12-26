/-! # spherical harmonic radial component (order 1019)
Formal Lean 4 verification for `compute_spherical_harm_1019` in angular expansion.
-/

/-- Linear recurrence model `x * 1019 + 1019` for spherical harmonic radial component order 1019. -/
def compute_spherical_harm_1019 (x : Nat) : Nat :=
  x * 1019 + 1019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_1019_pos (x : Nat) : compute_spherical_harm_1019 x > 0 := by
  dsimp [compute_spherical_harm_1019]
  omega

/-- Base value at zero equals `1019`. -/
theorem compute_spherical_harm_1019_zero : compute_spherical_harm_1019 0 = 1019 := by
  simp [compute_spherical_harm_1019]

/-- Constant-step recurrence `compute_spherical_harm_1019 (x + 1) = compute_spherical_harm_1019 x + 1019`. -/
theorem compute_spherical_harm_1019_succ (x : Nat) : compute_spherical_harm_1019 (x + 1) = compute_spherical_harm_1019 x + 1019 := by
  dsimp [compute_spherical_harm_1019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_1019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_1019 x < compute_spherical_harm_1019 y := by
  dsimp [compute_spherical_harm_1019]
  omega

/-- Injectivity of `compute_spherical_harm_1019` on `Nat`. -/
theorem compute_spherical_harm_1019_injective {x y : Nat} (h : compute_spherical_harm_1019 x = compute_spherical_harm_1019 y) : x = y := by
  dsimp [compute_spherical_harm_1019] at h
  omega

/-- Factorization `compute_spherical_harm_1019 x = 1019 * (x + 1)`. -/
theorem compute_spherical_harm_1019_factor (x : Nat) : compute_spherical_harm_1019 x = 1019 * (x + 1) := by
  dsimp [compute_spherical_harm_1019]
  omega

/-- Divisibility: `1019` divides every value of `compute_spherical_harm_1019`. -/
theorem compute_spherical_harm_1019_dvd (x : Nat) : 1019 ∣ compute_spherical_harm_1019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_1019]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_1019_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_1019 x ≤ compute_spherical_harm_1019 y := by
  dsimp [compute_spherical_harm_1019]
  omega

#guard compute_spherical_harm_1019 0 == 1019
#guard compute_spherical_harm_1019 1 == 2038
#guard compute_spherical_harm_1019 2 == 3057
#eval compute_spherical_harm_1019 2
