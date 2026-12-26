/-! # spherical harmonic radial component (order 1009)
Formal Lean 4 verification for `compute_spherical_harm_1009` in angular expansion.
-/

/-- Linear recurrence model `x * 1009 + 1009` for spherical harmonic radial component order 1009. -/
def compute_spherical_harm_1009 (x : Nat) : Nat :=
  x * 1009 + 1009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_1009_pos (x : Nat) : compute_spherical_harm_1009 x > 0 := by
  dsimp [compute_spherical_harm_1009]
  omega

/-- Base value at zero equals `1009`. -/
theorem compute_spherical_harm_1009_zero : compute_spherical_harm_1009 0 = 1009 := by
  simp [compute_spherical_harm_1009]

/-- Constant-step recurrence `compute_spherical_harm_1009 (x + 1) = compute_spherical_harm_1009 x + 1009`. -/
theorem compute_spherical_harm_1009_succ (x : Nat) : compute_spherical_harm_1009 (x + 1) = compute_spherical_harm_1009 x + 1009 := by
  dsimp [compute_spherical_harm_1009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_1009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_1009 x < compute_spherical_harm_1009 y := by
  dsimp [compute_spherical_harm_1009]
  omega

/-- Injectivity of `compute_spherical_harm_1009` on `Nat`. -/
theorem compute_spherical_harm_1009_injective {x y : Nat} (h : compute_spherical_harm_1009 x = compute_spherical_harm_1009 y) : x = y := by
  dsimp [compute_spherical_harm_1009] at h
  omega

/-- Factorization `compute_spherical_harm_1009 x = 1009 * (x + 1)`. -/
theorem compute_spherical_harm_1009_factor (x : Nat) : compute_spherical_harm_1009 x = 1009 * (x + 1) := by
  dsimp [compute_spherical_harm_1009]
  omega

/-- Divisibility: `1009` divides every value of `compute_spherical_harm_1009`. -/
theorem compute_spherical_harm_1009_dvd (x : Nat) : 1009 ∣ compute_spherical_harm_1009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_1009]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_1009_sum (x y : Nat) : compute_spherical_harm_1009 x + compute_spherical_harm_1009 y = (x + y) * 1009 + 2018 := by
  dsimp [compute_spherical_harm_1009]
  omega

#guard compute_spherical_harm_1009 0 == 1009
#guard compute_spherical_harm_1009 1 == 2018
#guard compute_spherical_harm_1009 2 == 3027
#eval compute_spherical_harm_1009 2
