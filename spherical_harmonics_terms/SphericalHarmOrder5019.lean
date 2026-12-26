/-! # spherical harmonic radial component (order 5019)
Formal Lean 4 verification for `compute_spherical_harm_5019` in angular expansion.
-/

/-- Linear recurrence model `x * 5019 + 5019` for spherical harmonic radial component order 5019. -/
def compute_spherical_harm_5019 (x : Nat) : Nat :=
  x * 5019 + 5019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_5019_pos (x : Nat) : compute_spherical_harm_5019 x > 0 := by
  dsimp [compute_spherical_harm_5019]
  omega

/-- Base value at zero equals `5019`. -/
theorem compute_spherical_harm_5019_zero : compute_spherical_harm_5019 0 = 5019 := by
  simp [compute_spherical_harm_5019]

/-- Constant-step recurrence `compute_spherical_harm_5019 (x + 1) = compute_spherical_harm_5019 x + 5019`. -/
theorem compute_spherical_harm_5019_succ (x : Nat) : compute_spherical_harm_5019 (x + 1) = compute_spherical_harm_5019 x + 5019 := by
  dsimp [compute_spherical_harm_5019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_5019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_5019 x < compute_spherical_harm_5019 y := by
  dsimp [compute_spherical_harm_5019]
  omega

/-- Injectivity of `compute_spherical_harm_5019` on `Nat`. -/
theorem compute_spherical_harm_5019_injective {x y : Nat} (h : compute_spherical_harm_5019 x = compute_spherical_harm_5019 y) : x = y := by
  dsimp [compute_spherical_harm_5019] at h
  omega

/-- Factorization `compute_spherical_harm_5019 x = 5019 * (x + 1)`. -/
theorem compute_spherical_harm_5019_factor (x : Nat) : compute_spherical_harm_5019 x = 5019 * (x + 1) := by
  dsimp [compute_spherical_harm_5019]
  omega

/-- Divisibility: `5019` divides every value of `compute_spherical_harm_5019`. -/
theorem compute_spherical_harm_5019_dvd (x : Nat) : 5019 ∣ compute_spherical_harm_5019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_5019]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_5019_sum (x y : Nat) : compute_spherical_harm_5019 x + compute_spherical_harm_5019 y = (x + y) * 5019 + 10038 := by
  dsimp [compute_spherical_harm_5019]
  omega

#guard compute_spherical_harm_5019 0 == 5019
#guard compute_spherical_harm_5019 1 == 10038
#guard compute_spherical_harm_5019 2 == 15057
#eval compute_spherical_harm_5019 2
