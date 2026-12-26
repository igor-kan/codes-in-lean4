/-! # spherical harmonic radial component (order 8009)
Formal Lean 4 verification for `compute_spherical_harm_8009` in angular expansion.
-/

/-- Linear recurrence model `x * 8009 + 8009` for spherical harmonic radial component order 8009. -/
def compute_spherical_harm_8009 (x : Nat) : Nat :=
  x * 8009 + 8009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_8009_pos (x : Nat) : compute_spherical_harm_8009 x > 0 := by
  dsimp [compute_spherical_harm_8009]
  omega

/-- Base value at zero equals `8009`. -/
theorem compute_spherical_harm_8009_zero : compute_spherical_harm_8009 0 = 8009 := by
  simp [compute_spherical_harm_8009]

/-- Constant-step recurrence `compute_spherical_harm_8009 (x + 1) = compute_spherical_harm_8009 x + 8009`. -/
theorem compute_spherical_harm_8009_succ (x : Nat) : compute_spherical_harm_8009 (x + 1) = compute_spherical_harm_8009 x + 8009 := by
  dsimp [compute_spherical_harm_8009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_8009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_8009 x < compute_spherical_harm_8009 y := by
  dsimp [compute_spherical_harm_8009]
  omega

/-- Injectivity of `compute_spherical_harm_8009` on `Nat`. -/
theorem compute_spherical_harm_8009_injective {x y : Nat} (h : compute_spherical_harm_8009 x = compute_spherical_harm_8009 y) : x = y := by
  dsimp [compute_spherical_harm_8009] at h
  omega

/-- Factorization `compute_spherical_harm_8009 x = 8009 * (x + 1)`. -/
theorem compute_spherical_harm_8009_factor (x : Nat) : compute_spherical_harm_8009 x = 8009 * (x + 1) := by
  dsimp [compute_spherical_harm_8009]
  omega

/-- Divisibility: `8009` divides every value of `compute_spherical_harm_8009`. -/
theorem compute_spherical_harm_8009_dvd (x : Nat) : 8009 ∣ compute_spherical_harm_8009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_8009]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_8009_sum (x y : Nat) : compute_spherical_harm_8009 x + compute_spherical_harm_8009 y = (x + y) * 8009 + 16018 := by
  dsimp [compute_spherical_harm_8009]
  omega

#guard compute_spherical_harm_8009 0 == 8009
#guard compute_spherical_harm_8009 1 == 16018
#guard compute_spherical_harm_8009 2 == 24027
#eval compute_spherical_harm_8009 2
