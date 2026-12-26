/-! # spherical harmonic radial component (order 2019)
Formal Lean 4 verification for `compute_spherical_harm_2019` in angular expansion.
-/

/-- Linear recurrence model `x * 2019 + 2019` for spherical harmonic radial component order 2019. -/
def compute_spherical_harm_2019 (x : Nat) : Nat :=
  x * 2019 + 2019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_2019_pos (x : Nat) : compute_spherical_harm_2019 x > 0 := by
  dsimp [compute_spherical_harm_2019]
  omega

/-- Base value at zero equals `2019`. -/
theorem compute_spherical_harm_2019_zero : compute_spherical_harm_2019 0 = 2019 := by
  simp [compute_spherical_harm_2019]

/-- Constant-step recurrence `compute_spherical_harm_2019 (x + 1) = compute_spherical_harm_2019 x + 2019`. -/
theorem compute_spherical_harm_2019_succ (x : Nat) : compute_spherical_harm_2019 (x + 1) = compute_spherical_harm_2019 x + 2019 := by
  dsimp [compute_spherical_harm_2019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_2019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_2019 x < compute_spherical_harm_2019 y := by
  dsimp [compute_spherical_harm_2019]
  omega

/-- Injectivity of `compute_spherical_harm_2019` on `Nat`. -/
theorem compute_spherical_harm_2019_injective {x y : Nat} (h : compute_spherical_harm_2019 x = compute_spherical_harm_2019 y) : x = y := by
  dsimp [compute_spherical_harm_2019] at h
  omega

/-- Factorization `compute_spherical_harm_2019 x = 2019 * (x + 1)`. -/
theorem compute_spherical_harm_2019_factor (x : Nat) : compute_spherical_harm_2019 x = 2019 * (x + 1) := by
  dsimp [compute_spherical_harm_2019]
  omega

/-- Divisibility: `2019` divides every value of `compute_spherical_harm_2019`. -/
theorem compute_spherical_harm_2019_dvd (x : Nat) : 2019 ∣ compute_spherical_harm_2019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_2019]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_2019_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_2019 x ≤ compute_spherical_harm_2019 y := by
  dsimp [compute_spherical_harm_2019]
  omega

#guard compute_spherical_harm_2019 0 == 2019
#guard compute_spherical_harm_2019 1 == 4038
#guard compute_spherical_harm_2019 2 == 6057
#eval compute_spherical_harm_2019 2
