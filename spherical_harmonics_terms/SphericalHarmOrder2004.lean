/-! # spherical harmonic radial component (order 2004)
Formal Lean 4 verification for `compute_spherical_harm_2004` in angular expansion.
-/

/-- Linear recurrence model `x * 2004 + 2004` for spherical harmonic radial component order 2004. -/
def compute_spherical_harm_2004 (x : Nat) : Nat :=
  x * 2004 + 2004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_2004_pos (x : Nat) : compute_spherical_harm_2004 x > 0 := by
  dsimp [compute_spherical_harm_2004]
  omega

/-- Base value at zero equals `2004`. -/
theorem compute_spherical_harm_2004_zero : compute_spherical_harm_2004 0 = 2004 := by
  simp [compute_spherical_harm_2004]

/-- Constant-step recurrence `compute_spherical_harm_2004 (x + 1) = compute_spherical_harm_2004 x + 2004`. -/
theorem compute_spherical_harm_2004_succ (x : Nat) : compute_spherical_harm_2004 (x + 1) = compute_spherical_harm_2004 x + 2004 := by
  dsimp [compute_spherical_harm_2004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_2004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_2004 x < compute_spherical_harm_2004 y := by
  dsimp [compute_spherical_harm_2004]
  omega

/-- Injectivity of `compute_spherical_harm_2004` on `Nat`. -/
theorem compute_spherical_harm_2004_injective {x y : Nat} (h : compute_spherical_harm_2004 x = compute_spherical_harm_2004 y) : x = y := by
  dsimp [compute_spherical_harm_2004] at h
  omega

/-- Factorization `compute_spherical_harm_2004 x = 2004 * (x + 1)`. -/
theorem compute_spherical_harm_2004_factor (x : Nat) : compute_spherical_harm_2004 x = 2004 * (x + 1) := by
  dsimp [compute_spherical_harm_2004]
  omega

/-- Divisibility: `2004` divides every value of `compute_spherical_harm_2004`. -/
theorem compute_spherical_harm_2004_dvd (x : Nat) : 2004 ∣ compute_spherical_harm_2004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_2004]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_2004_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_2004 x ≤ compute_spherical_harm_2004 y := by
  dsimp [compute_spherical_harm_2004]
  omega

#guard compute_spherical_harm_2004 0 == 2004
#guard compute_spherical_harm_2004 1 == 4008
#guard compute_spherical_harm_2004 2 == 6012
#eval compute_spherical_harm_2004 2
