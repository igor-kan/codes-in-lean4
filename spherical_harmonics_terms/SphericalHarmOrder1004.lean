/-! # spherical harmonic radial component (order 1004)
Formal Lean 4 verification for `compute_spherical_harm_1004` in angular expansion.
-/

/-- Linear recurrence model `x * 1004 + 1004` for spherical harmonic radial component order 1004. -/
def compute_spherical_harm_1004 (x : Nat) : Nat :=
  x * 1004 + 1004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_1004_pos (x : Nat) : compute_spherical_harm_1004 x > 0 := by
  dsimp [compute_spherical_harm_1004]
  omega

/-- Base value at zero equals `1004`. -/
theorem compute_spherical_harm_1004_zero : compute_spherical_harm_1004 0 = 1004 := by
  simp [compute_spherical_harm_1004]

/-- Constant-step recurrence `compute_spherical_harm_1004 (x + 1) = compute_spherical_harm_1004 x + 1004`. -/
theorem compute_spherical_harm_1004_succ (x : Nat) : compute_spherical_harm_1004 (x + 1) = compute_spherical_harm_1004 x + 1004 := by
  dsimp [compute_spherical_harm_1004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_1004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_1004 x < compute_spherical_harm_1004 y := by
  dsimp [compute_spherical_harm_1004]
  omega

/-- Injectivity of `compute_spherical_harm_1004` on `Nat`. -/
theorem compute_spherical_harm_1004_injective {x y : Nat} (h : compute_spherical_harm_1004 x = compute_spherical_harm_1004 y) : x = y := by
  dsimp [compute_spherical_harm_1004] at h
  omega

/-- Factorization `compute_spherical_harm_1004 x = 1004 * (x + 1)`. -/
theorem compute_spherical_harm_1004_factor (x : Nat) : compute_spherical_harm_1004 x = 1004 * (x + 1) := by
  dsimp [compute_spherical_harm_1004]
  omega

/-- Divisibility: `1004` divides every value of `compute_spherical_harm_1004`. -/
theorem compute_spherical_harm_1004_dvd (x : Nat) : 1004 ∣ compute_spherical_harm_1004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_1004]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_1004_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_1004 x ≤ compute_spherical_harm_1004 y := by
  dsimp [compute_spherical_harm_1004]
  omega

#guard compute_spherical_harm_1004 0 == 1004
#guard compute_spherical_harm_1004 1 == 2008
#guard compute_spherical_harm_1004 2 == 3012
#eval compute_spherical_harm_1004 2
