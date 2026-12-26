/-! # spherical harmonic radial component (order 3004)
Formal Lean 4 verification for `compute_spherical_harm_3004` in angular expansion.
-/

/-- Linear recurrence model `x * 3004 + 3004` for spherical harmonic radial component order 3004. -/
def compute_spherical_harm_3004 (x : Nat) : Nat :=
  x * 3004 + 3004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_3004_pos (x : Nat) : compute_spherical_harm_3004 x > 0 := by
  dsimp [compute_spherical_harm_3004]
  omega

/-- Base value at zero equals `3004`. -/
theorem compute_spherical_harm_3004_zero : compute_spherical_harm_3004 0 = 3004 := by
  simp [compute_spherical_harm_3004]

/-- Constant-step recurrence `compute_spherical_harm_3004 (x + 1) = compute_spherical_harm_3004 x + 3004`. -/
theorem compute_spherical_harm_3004_succ (x : Nat) : compute_spherical_harm_3004 (x + 1) = compute_spherical_harm_3004 x + 3004 := by
  dsimp [compute_spherical_harm_3004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_3004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_3004 x < compute_spherical_harm_3004 y := by
  dsimp [compute_spherical_harm_3004]
  omega

/-- Injectivity of `compute_spherical_harm_3004` on `Nat`. -/
theorem compute_spherical_harm_3004_injective {x y : Nat} (h : compute_spherical_harm_3004 x = compute_spherical_harm_3004 y) : x = y := by
  dsimp [compute_spherical_harm_3004] at h
  omega

/-- Factorization `compute_spherical_harm_3004 x = 3004 * (x + 1)`. -/
theorem compute_spherical_harm_3004_factor (x : Nat) : compute_spherical_harm_3004 x = 3004 * (x + 1) := by
  dsimp [compute_spherical_harm_3004]
  omega

/-- Divisibility: `3004` divides every value of `compute_spherical_harm_3004`. -/
theorem compute_spherical_harm_3004_dvd (x : Nat) : 3004 ∣ compute_spherical_harm_3004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_3004]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_3004_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_3004 x ≤ compute_spherical_harm_3004 y := by
  dsimp [compute_spherical_harm_3004]
  omega

#guard compute_spherical_harm_3004 0 == 3004
#guard compute_spherical_harm_3004 1 == 6008
#guard compute_spherical_harm_3004 2 == 9012
#eval compute_spherical_harm_3004 2
