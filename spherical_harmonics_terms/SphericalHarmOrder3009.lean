/-! # spherical harmonic radial component (order 3009)
Formal Lean 4 verification for `compute_spherical_harm_3009` in angular expansion.
-/

/-- Linear recurrence model `x * 3009 + 3009` for spherical harmonic radial component order 3009. -/
def compute_spherical_harm_3009 (x : Nat) : Nat :=
  x * 3009 + 3009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_3009_pos (x : Nat) : compute_spherical_harm_3009 x > 0 := by
  dsimp [compute_spherical_harm_3009]
  omega

/-- Base value at zero equals `3009`. -/
theorem compute_spherical_harm_3009_zero : compute_spherical_harm_3009 0 = 3009 := by
  simp [compute_spherical_harm_3009]

/-- Constant-step recurrence `compute_spherical_harm_3009 (x + 1) = compute_spherical_harm_3009 x + 3009`. -/
theorem compute_spherical_harm_3009_succ (x : Nat) : compute_spherical_harm_3009 (x + 1) = compute_spherical_harm_3009 x + 3009 := by
  dsimp [compute_spherical_harm_3009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_3009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_3009 x < compute_spherical_harm_3009 y := by
  dsimp [compute_spherical_harm_3009]
  omega

/-- Injectivity of `compute_spherical_harm_3009` on `Nat`. -/
theorem compute_spherical_harm_3009_injective {x y : Nat} (h : compute_spherical_harm_3009 x = compute_spherical_harm_3009 y) : x = y := by
  dsimp [compute_spherical_harm_3009] at h
  omega

/-- Factorization `compute_spherical_harm_3009 x = 3009 * (x + 1)`. -/
theorem compute_spherical_harm_3009_factor (x : Nat) : compute_spherical_harm_3009 x = 3009 * (x + 1) := by
  dsimp [compute_spherical_harm_3009]
  omega

/-- Divisibility: `3009` divides every value of `compute_spherical_harm_3009`. -/
theorem compute_spherical_harm_3009_dvd (x : Nat) : 3009 ∣ compute_spherical_harm_3009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_3009]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_3009_sum (x y : Nat) : compute_spherical_harm_3009 x + compute_spherical_harm_3009 y = (x + y) * 3009 + 6018 := by
  dsimp [compute_spherical_harm_3009]
  omega

#guard compute_spherical_harm_3009 0 == 3009
#guard compute_spherical_harm_3009 1 == 6018
#guard compute_spherical_harm_3009 2 == 9027
#eval compute_spherical_harm_3009 2
