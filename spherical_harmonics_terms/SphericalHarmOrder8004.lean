/-! # spherical harmonic radial component (order 8004)
Formal Lean 4 verification for `compute_spherical_harm_8004` in angular expansion.
-/

/-- Linear recurrence model `x * 8004 + 8004` for spherical harmonic radial component order 8004. -/
def compute_spherical_harm_8004 (x : Nat) : Nat :=
  x * 8004 + 8004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_8004_pos (x : Nat) : compute_spherical_harm_8004 x > 0 := by
  dsimp [compute_spherical_harm_8004]
  omega

/-- Base value at zero equals `8004`. -/
theorem compute_spherical_harm_8004_zero : compute_spherical_harm_8004 0 = 8004 := by
  simp [compute_spherical_harm_8004]

/-- Constant-step recurrence `compute_spherical_harm_8004 (x + 1) = compute_spherical_harm_8004 x + 8004`. -/
theorem compute_spherical_harm_8004_succ (x : Nat) : compute_spherical_harm_8004 (x + 1) = compute_spherical_harm_8004 x + 8004 := by
  dsimp [compute_spherical_harm_8004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_8004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_8004 x < compute_spherical_harm_8004 y := by
  dsimp [compute_spherical_harm_8004]
  omega

/-- Injectivity of `compute_spherical_harm_8004` on `Nat`. -/
theorem compute_spherical_harm_8004_injective {x y : Nat} (h : compute_spherical_harm_8004 x = compute_spherical_harm_8004 y) : x = y := by
  dsimp [compute_spherical_harm_8004] at h
  omega

/-- Factorization `compute_spherical_harm_8004 x = 8004 * (x + 1)`. -/
theorem compute_spherical_harm_8004_factor (x : Nat) : compute_spherical_harm_8004 x = 8004 * (x + 1) := by
  dsimp [compute_spherical_harm_8004]
  omega

/-- Divisibility: `8004` divides every value of `compute_spherical_harm_8004`. -/
theorem compute_spherical_harm_8004_dvd (x : Nat) : 8004 ∣ compute_spherical_harm_8004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_8004]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_8004_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_8004 x ≤ compute_spherical_harm_8004 y := by
  dsimp [compute_spherical_harm_8004]
  omega

#guard compute_spherical_harm_8004 0 == 8004
#guard compute_spherical_harm_8004 1 == 16008
#guard compute_spherical_harm_8004 2 == 24012
#eval compute_spherical_harm_8004 2
