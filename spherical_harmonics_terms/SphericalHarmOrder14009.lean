/-! # spherical harmonic radial component (order 14009)
Formal Lean 4 verification for `compute_spherical_harm_14009` in angular expansion.
-/

/-- Linear recurrence model `x * 14009 + 14009` for spherical harmonic radial component order 14009. -/
def compute_spherical_harm_14009 (x : Nat) : Nat :=
  x * 14009 + 14009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_14009_pos (x : Nat) : compute_spherical_harm_14009 x > 0 := by
  dsimp [compute_spherical_harm_14009]
  omega

/-- Base value at zero equals `14009`. -/
theorem compute_spherical_harm_14009_zero : compute_spherical_harm_14009 0 = 14009 := by
  simp [compute_spherical_harm_14009]

/-- Constant-step recurrence `compute_spherical_harm_14009 (x + 1) = compute_spherical_harm_14009 x + 14009`. -/
theorem compute_spherical_harm_14009_succ (x : Nat) : compute_spherical_harm_14009 (x + 1) = compute_spherical_harm_14009 x + 14009 := by
  dsimp [compute_spherical_harm_14009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_14009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_14009 x < compute_spherical_harm_14009 y := by
  dsimp [compute_spherical_harm_14009]
  omega

/-- Injectivity of `compute_spherical_harm_14009` on `Nat`. -/
theorem compute_spherical_harm_14009_injective {x y : Nat} (h : compute_spherical_harm_14009 x = compute_spherical_harm_14009 y) : x = y := by
  dsimp [compute_spherical_harm_14009] at h
  omega

/-- Factorization `compute_spherical_harm_14009 x = 14009 * (x + 1)`. -/
theorem compute_spherical_harm_14009_factor (x : Nat) : compute_spherical_harm_14009 x = 14009 * (x + 1) := by
  dsimp [compute_spherical_harm_14009]
  omega

/-- Divisibility: `14009` divides every value of `compute_spherical_harm_14009`. -/
theorem compute_spherical_harm_14009_dvd (x : Nat) : 14009 ∣ compute_spherical_harm_14009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_14009]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_14009_sum (x y : Nat) : compute_spherical_harm_14009 x + compute_spherical_harm_14009 y = (x + y) * 14009 + 28018 := by
  dsimp [compute_spherical_harm_14009]
  omega

#guard compute_spherical_harm_14009 0 == 14009
#guard compute_spherical_harm_14009 1 == 28018
#guard compute_spherical_harm_14009 2 == 42027
#eval compute_spherical_harm_14009 2
