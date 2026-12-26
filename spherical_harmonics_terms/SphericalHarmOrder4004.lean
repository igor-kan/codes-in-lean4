/-! # spherical harmonic radial component (order 4004)
Formal Lean 4 verification for `compute_spherical_harm_4004` in angular expansion.
-/

/-- Linear recurrence model `x * 4004 + 4004` for spherical harmonic radial component order 4004. -/
def compute_spherical_harm_4004 (x : Nat) : Nat :=
  x * 4004 + 4004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4004_pos (x : Nat) : compute_spherical_harm_4004 x > 0 := by
  dsimp [compute_spherical_harm_4004]
  omega

/-- Base value at zero equals `4004`. -/
theorem compute_spherical_harm_4004_zero : compute_spherical_harm_4004 0 = 4004 := by
  simp [compute_spherical_harm_4004]

/-- Constant-step recurrence `compute_spherical_harm_4004 (x + 1) = compute_spherical_harm_4004 x + 4004`. -/
theorem compute_spherical_harm_4004_succ (x : Nat) : compute_spherical_harm_4004 (x + 1) = compute_spherical_harm_4004 x + 4004 := by
  dsimp [compute_spherical_harm_4004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4004 x < compute_spherical_harm_4004 y := by
  dsimp [compute_spherical_harm_4004]
  omega

/-- Injectivity of `compute_spherical_harm_4004` on `Nat`. -/
theorem compute_spherical_harm_4004_injective {x y : Nat} (h : compute_spherical_harm_4004 x = compute_spherical_harm_4004 y) : x = y := by
  dsimp [compute_spherical_harm_4004] at h
  omega

/-- Factorization `compute_spherical_harm_4004 x = 4004 * (x + 1)`. -/
theorem compute_spherical_harm_4004_factor (x : Nat) : compute_spherical_harm_4004 x = 4004 * (x + 1) := by
  dsimp [compute_spherical_harm_4004]
  omega

/-- Divisibility: `4004` divides every value of `compute_spherical_harm_4004`. -/
theorem compute_spherical_harm_4004_dvd (x : Nat) : 4004 ∣ compute_spherical_harm_4004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4004]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_4004_sum (x y : Nat) : compute_spherical_harm_4004 x + compute_spherical_harm_4004 y = (x + y) * 4004 + 8008 := by
  dsimp [compute_spherical_harm_4004]
  omega

#guard compute_spherical_harm_4004 0 == 4004
#guard compute_spherical_harm_4004 1 == 8008
#guard compute_spherical_harm_4004 2 == 12012
#eval compute_spherical_harm_4004 2
