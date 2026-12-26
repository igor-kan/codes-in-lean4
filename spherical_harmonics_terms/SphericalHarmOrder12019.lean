/-! # spherical harmonic radial component (order 12019)
Formal Lean 4 verification for `compute_spherical_harm_12019` in angular expansion.
-/

/-- Linear recurrence model `x * 12019 + 12019` for spherical harmonic radial component order 12019. -/
def compute_spherical_harm_12019 (x : Nat) : Nat :=
  x * 12019 + 12019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_12019_pos (x : Nat) : compute_spherical_harm_12019 x > 0 := by
  dsimp [compute_spherical_harm_12019]
  omega

/-- Base value at zero equals `12019`. -/
theorem compute_spherical_harm_12019_zero : compute_spherical_harm_12019 0 = 12019 := by
  simp [compute_spherical_harm_12019]

/-- Constant-step recurrence `compute_spherical_harm_12019 (x + 1) = compute_spherical_harm_12019 x + 12019`. -/
theorem compute_spherical_harm_12019_succ (x : Nat) : compute_spherical_harm_12019 (x + 1) = compute_spherical_harm_12019 x + 12019 := by
  dsimp [compute_spherical_harm_12019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_12019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_12019 x < compute_spherical_harm_12019 y := by
  dsimp [compute_spherical_harm_12019]
  omega

/-- Injectivity of `compute_spherical_harm_12019` on `Nat`. -/
theorem compute_spherical_harm_12019_injective {x y : Nat} (h : compute_spherical_harm_12019 x = compute_spherical_harm_12019 y) : x = y := by
  dsimp [compute_spherical_harm_12019] at h
  omega

/-- Factorization `compute_spherical_harm_12019 x = 12019 * (x + 1)`. -/
theorem compute_spherical_harm_12019_factor (x : Nat) : compute_spherical_harm_12019 x = 12019 * (x + 1) := by
  dsimp [compute_spherical_harm_12019]
  omega

/-- Divisibility: `12019` divides every value of `compute_spherical_harm_12019`. -/
theorem compute_spherical_harm_12019_dvd (x : Nat) : 12019 ∣ compute_spherical_harm_12019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_12019]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_12019_sum (x y : Nat) : compute_spherical_harm_12019 x + compute_spherical_harm_12019 y = (x + y) * 12019 + 24038 := by
  dsimp [compute_spherical_harm_12019]
  omega

#guard compute_spherical_harm_12019 0 == 12019
#guard compute_spherical_harm_12019 1 == 24038
#guard compute_spherical_harm_12019 2 == 36057
#eval compute_spherical_harm_12019 2
