/-! # spherical harmonic radial component (order 5004)
Formal Lean 4 verification for `compute_spherical_harm_5004` in angular expansion.
-/

/-- Linear recurrence model `x * 5004 + 5004` for spherical harmonic radial component order 5004. -/
def compute_spherical_harm_5004 (x : Nat) : Nat :=
  x * 5004 + 5004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_5004_pos (x : Nat) : compute_spherical_harm_5004 x > 0 := by
  dsimp [compute_spherical_harm_5004]
  omega

/-- Base value at zero equals `5004`. -/
theorem compute_spherical_harm_5004_zero : compute_spherical_harm_5004 0 = 5004 := by
  simp [compute_spherical_harm_5004]

/-- Constant-step recurrence `compute_spherical_harm_5004 (x + 1) = compute_spherical_harm_5004 x + 5004`. -/
theorem compute_spherical_harm_5004_succ (x : Nat) : compute_spherical_harm_5004 (x + 1) = compute_spherical_harm_5004 x + 5004 := by
  dsimp [compute_spherical_harm_5004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_5004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_5004 x < compute_spherical_harm_5004 y := by
  dsimp [compute_spherical_harm_5004]
  omega

/-- Injectivity of `compute_spherical_harm_5004` on `Nat`. -/
theorem compute_spherical_harm_5004_injective {x y : Nat} (h : compute_spherical_harm_5004 x = compute_spherical_harm_5004 y) : x = y := by
  dsimp [compute_spherical_harm_5004] at h
  omega

/-- Factorization `compute_spherical_harm_5004 x = 5004 * (x + 1)`. -/
theorem compute_spherical_harm_5004_factor (x : Nat) : compute_spherical_harm_5004 x = 5004 * (x + 1) := by
  dsimp [compute_spherical_harm_5004]
  omega

/-- Divisibility: `5004` divides every value of `compute_spherical_harm_5004`. -/
theorem compute_spherical_harm_5004_dvd (x : Nat) : 5004 ∣ compute_spherical_harm_5004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_5004]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_5004_sum (x y : Nat) : compute_spherical_harm_5004 x + compute_spherical_harm_5004 y = (x + y) * 5004 + 10008 := by
  dsimp [compute_spherical_harm_5004]
  omega

#guard compute_spherical_harm_5004 0 == 5004
#guard compute_spherical_harm_5004 1 == 10008
#guard compute_spherical_harm_5004 2 == 15012
#eval compute_spherical_harm_5004 2
