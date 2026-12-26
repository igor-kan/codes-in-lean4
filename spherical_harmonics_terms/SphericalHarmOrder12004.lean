/-! # spherical harmonic radial component (order 12004)
Formal Lean 4 verification for `compute_spherical_harm_12004` in angular expansion.
-/

/-- Linear recurrence model `x * 12004 + 12004` for spherical harmonic radial component order 12004. -/
def compute_spherical_harm_12004 (x : Nat) : Nat :=
  x * 12004 + 12004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_12004_pos (x : Nat) : compute_spherical_harm_12004 x > 0 := by
  dsimp [compute_spherical_harm_12004]
  omega

/-- Base value at zero equals `12004`. -/
theorem compute_spherical_harm_12004_zero : compute_spherical_harm_12004 0 = 12004 := by
  simp [compute_spherical_harm_12004]

/-- Constant-step recurrence `compute_spherical_harm_12004 (x + 1) = compute_spherical_harm_12004 x + 12004`. -/
theorem compute_spherical_harm_12004_succ (x : Nat) : compute_spherical_harm_12004 (x + 1) = compute_spherical_harm_12004 x + 12004 := by
  dsimp [compute_spherical_harm_12004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_12004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_12004 x < compute_spherical_harm_12004 y := by
  dsimp [compute_spherical_harm_12004]
  omega

/-- Injectivity of `compute_spherical_harm_12004` on `Nat`. -/
theorem compute_spherical_harm_12004_injective {x y : Nat} (h : compute_spherical_harm_12004 x = compute_spherical_harm_12004 y) : x = y := by
  dsimp [compute_spherical_harm_12004] at h
  omega

/-- Factorization `compute_spherical_harm_12004 x = 12004 * (x + 1)`. -/
theorem compute_spherical_harm_12004_factor (x : Nat) : compute_spherical_harm_12004 x = 12004 * (x + 1) := by
  dsimp [compute_spherical_harm_12004]
  omega

/-- Divisibility: `12004` divides every value of `compute_spherical_harm_12004`. -/
theorem compute_spherical_harm_12004_dvd (x : Nat) : 12004 ∣ compute_spherical_harm_12004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_12004]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_12004_sum (x y : Nat) : compute_spherical_harm_12004 x + compute_spherical_harm_12004 y = (x + y) * 12004 + 24008 := by
  dsimp [compute_spherical_harm_12004]
  omega

#guard compute_spherical_harm_12004 0 == 12004
#guard compute_spherical_harm_12004 1 == 24008
#guard compute_spherical_harm_12004 2 == 36012
#eval compute_spherical_harm_12004 2
