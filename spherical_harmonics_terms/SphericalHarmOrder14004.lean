/-! # spherical harmonic radial component (order 14004)
Formal Lean 4 verification for `compute_spherical_harm_14004` in angular expansion.
-/

/-- Linear recurrence model `x * 14004 + 14004` for spherical harmonic radial component order 14004. -/
def compute_spherical_harm_14004 (x : Nat) : Nat :=
  x * 14004 + 14004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_14004_pos (x : Nat) : compute_spherical_harm_14004 x > 0 := by
  dsimp [compute_spherical_harm_14004]
  omega

/-- Base value at zero equals `14004`. -/
theorem compute_spherical_harm_14004_zero : compute_spherical_harm_14004 0 = 14004 := by
  simp [compute_spherical_harm_14004]

/-- Constant-step recurrence `compute_spherical_harm_14004 (x + 1) = compute_spherical_harm_14004 x + 14004`. -/
theorem compute_spherical_harm_14004_succ (x : Nat) : compute_spherical_harm_14004 (x + 1) = compute_spherical_harm_14004 x + 14004 := by
  dsimp [compute_spherical_harm_14004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_14004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_14004 x < compute_spherical_harm_14004 y := by
  dsimp [compute_spherical_harm_14004]
  omega

/-- Injectivity of `compute_spherical_harm_14004` on `Nat`. -/
theorem compute_spherical_harm_14004_injective {x y : Nat} (h : compute_spherical_harm_14004 x = compute_spherical_harm_14004 y) : x = y := by
  dsimp [compute_spherical_harm_14004] at h
  omega

/-- Factorization `compute_spherical_harm_14004 x = 14004 * (x + 1)`. -/
theorem compute_spherical_harm_14004_factor (x : Nat) : compute_spherical_harm_14004 x = 14004 * (x + 1) := by
  dsimp [compute_spherical_harm_14004]
  omega

/-- Divisibility: `14004` divides every value of `compute_spherical_harm_14004`. -/
theorem compute_spherical_harm_14004_dvd (x : Nat) : 14004 ∣ compute_spherical_harm_14004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_14004]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_14004_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_14004 x ≤ compute_spherical_harm_14004 y := by
  dsimp [compute_spherical_harm_14004]
  omega

#guard compute_spherical_harm_14004 0 == 14004
#guard compute_spherical_harm_14004 1 == 28008
#guard compute_spherical_harm_14004 2 == 42012
#eval compute_spherical_harm_14004 2
