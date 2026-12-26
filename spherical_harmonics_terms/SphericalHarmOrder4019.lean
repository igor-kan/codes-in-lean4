/-! # spherical harmonic radial component (order 4019)
Formal Lean 4 verification for `compute_spherical_harm_4019` in angular expansion.
-/

/-- Linear recurrence model `x * 4019 + 4019` for spherical harmonic radial component order 4019. -/
def compute_spherical_harm_4019 (x : Nat) : Nat :=
  x * 4019 + 4019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4019_pos (x : Nat) : compute_spherical_harm_4019 x > 0 := by
  dsimp [compute_spherical_harm_4019]
  omega

/-- Base value at zero equals `4019`. -/
theorem compute_spherical_harm_4019_zero : compute_spherical_harm_4019 0 = 4019 := by
  simp [compute_spherical_harm_4019]

/-- Constant-step recurrence `compute_spherical_harm_4019 (x + 1) = compute_spherical_harm_4019 x + 4019`. -/
theorem compute_spherical_harm_4019_succ (x : Nat) : compute_spherical_harm_4019 (x + 1) = compute_spherical_harm_4019 x + 4019 := by
  dsimp [compute_spherical_harm_4019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4019 x < compute_spherical_harm_4019 y := by
  dsimp [compute_spherical_harm_4019]
  omega

/-- Injectivity of `compute_spherical_harm_4019` on `Nat`. -/
theorem compute_spherical_harm_4019_injective {x y : Nat} (h : compute_spherical_harm_4019 x = compute_spherical_harm_4019 y) : x = y := by
  dsimp [compute_spherical_harm_4019] at h
  omega

/-- Factorization `compute_spherical_harm_4019 x = 4019 * (x + 1)`. -/
theorem compute_spherical_harm_4019_factor (x : Nat) : compute_spherical_harm_4019 x = 4019 * (x + 1) := by
  dsimp [compute_spherical_harm_4019]
  omega

/-- Divisibility: `4019` divides every value of `compute_spherical_harm_4019`. -/
theorem compute_spherical_harm_4019_dvd (x : Nat) : 4019 ∣ compute_spherical_harm_4019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4019]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_4019_sum (x y : Nat) : compute_spherical_harm_4019 x + compute_spherical_harm_4019 y = (x + y) * 4019 + 8038 := by
  dsimp [compute_spherical_harm_4019]
  omega

#guard compute_spherical_harm_4019 0 == 4019
#guard compute_spherical_harm_4019 1 == 8038
#guard compute_spherical_harm_4019 2 == 12057
#eval compute_spherical_harm_4019 2
