/-! # spherical harmonic radial component (order 2009)
Formal Lean 4 verification for `compute_spherical_harm_2009` in angular expansion.
-/

/-- Linear recurrence model `x * 2009 + 2009` for spherical harmonic radial component order 2009. -/
def compute_spherical_harm_2009 (x : Nat) : Nat :=
  x * 2009 + 2009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_2009_pos (x : Nat) : compute_spherical_harm_2009 x > 0 := by
  dsimp [compute_spherical_harm_2009]
  omega

/-- Base value at zero equals `2009`. -/
theorem compute_spherical_harm_2009_zero : compute_spherical_harm_2009 0 = 2009 := by
  simp [compute_spherical_harm_2009]

/-- Constant-step recurrence `compute_spherical_harm_2009 (x + 1) = compute_spherical_harm_2009 x + 2009`. -/
theorem compute_spherical_harm_2009_succ (x : Nat) : compute_spherical_harm_2009 (x + 1) = compute_spherical_harm_2009 x + 2009 := by
  dsimp [compute_spherical_harm_2009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_2009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_2009 x < compute_spherical_harm_2009 y := by
  dsimp [compute_spherical_harm_2009]
  omega

/-- Injectivity of `compute_spherical_harm_2009` on `Nat`. -/
theorem compute_spherical_harm_2009_injective {x y : Nat} (h : compute_spherical_harm_2009 x = compute_spherical_harm_2009 y) : x = y := by
  dsimp [compute_spherical_harm_2009] at h
  omega

/-- Factorization `compute_spherical_harm_2009 x = 2009 * (x + 1)`. -/
theorem compute_spherical_harm_2009_factor (x : Nat) : compute_spherical_harm_2009 x = 2009 * (x + 1) := by
  dsimp [compute_spherical_harm_2009]
  omega

/-- Divisibility: `2009` divides every value of `compute_spherical_harm_2009`. -/
theorem compute_spherical_harm_2009_dvd (x : Nat) : 2009 ∣ compute_spherical_harm_2009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_2009]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_2009_sum (x y : Nat) : compute_spherical_harm_2009 x + compute_spherical_harm_2009 y = (x + y) * 2009 + 4018 := by
  dsimp [compute_spherical_harm_2009]
  omega

#guard compute_spherical_harm_2009 0 == 2009
#guard compute_spherical_harm_2009 1 == 4018
#guard compute_spherical_harm_2009 2 == 6027
#eval compute_spherical_harm_2009 2
