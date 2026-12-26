/-! # spherical harmonic radial component (order 9004)
Formal Lean 4 verification for `compute_spherical_harm_9004` in angular expansion.
-/

/-- Linear recurrence model `x * 9004 + 9004` for spherical harmonic radial component order 9004. -/
def compute_spherical_harm_9004 (x : Nat) : Nat :=
  x * 9004 + 9004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_9004_pos (x : Nat) : compute_spherical_harm_9004 x > 0 := by
  dsimp [compute_spherical_harm_9004]
  omega

/-- Base value at zero equals `9004`. -/
theorem compute_spherical_harm_9004_zero : compute_spherical_harm_9004 0 = 9004 := by
  simp [compute_spherical_harm_9004]

/-- Constant-step recurrence `compute_spherical_harm_9004 (x + 1) = compute_spherical_harm_9004 x + 9004`. -/
theorem compute_spherical_harm_9004_succ (x : Nat) : compute_spherical_harm_9004 (x + 1) = compute_spherical_harm_9004 x + 9004 := by
  dsimp [compute_spherical_harm_9004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_9004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_9004 x < compute_spherical_harm_9004 y := by
  dsimp [compute_spherical_harm_9004]
  omega

/-- Injectivity of `compute_spherical_harm_9004` on `Nat`. -/
theorem compute_spherical_harm_9004_injective {x y : Nat} (h : compute_spherical_harm_9004 x = compute_spherical_harm_9004 y) : x = y := by
  dsimp [compute_spherical_harm_9004] at h
  omega

/-- Factorization `compute_spherical_harm_9004 x = 9004 * (x + 1)`. -/
theorem compute_spherical_harm_9004_factor (x : Nat) : compute_spherical_harm_9004 x = 9004 * (x + 1) := by
  dsimp [compute_spherical_harm_9004]
  omega

/-- Divisibility: `9004` divides every value of `compute_spherical_harm_9004`. -/
theorem compute_spherical_harm_9004_dvd (x : Nat) : 9004 ∣ compute_spherical_harm_9004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_9004]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_9004_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_9004 x ≤ compute_spherical_harm_9004 y := by
  dsimp [compute_spherical_harm_9004]
  omega

#guard compute_spherical_harm_9004 0 == 9004
#guard compute_spherical_harm_9004 1 == 18008
#guard compute_spherical_harm_9004 2 == 27012
#eval compute_spherical_harm_9004 2
