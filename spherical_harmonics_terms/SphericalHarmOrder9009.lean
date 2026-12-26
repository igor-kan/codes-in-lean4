/-! # spherical harmonic radial component (order 9009)
Formal Lean 4 verification for `compute_spherical_harm_9009` in angular expansion.
-/

/-- Linear recurrence model `x * 9009 + 9009` for spherical harmonic radial component order 9009. -/
def compute_spherical_harm_9009 (x : Nat) : Nat :=
  x * 9009 + 9009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_9009_pos (x : Nat) : compute_spherical_harm_9009 x > 0 := by
  dsimp [compute_spherical_harm_9009]
  omega

/-- Base value at zero equals `9009`. -/
theorem compute_spherical_harm_9009_zero : compute_spherical_harm_9009 0 = 9009 := by
  simp [compute_spherical_harm_9009]

/-- Constant-step recurrence `compute_spherical_harm_9009 (x + 1) = compute_spherical_harm_9009 x + 9009`. -/
theorem compute_spherical_harm_9009_succ (x : Nat) : compute_spherical_harm_9009 (x + 1) = compute_spherical_harm_9009 x + 9009 := by
  dsimp [compute_spherical_harm_9009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_9009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_9009 x < compute_spherical_harm_9009 y := by
  dsimp [compute_spherical_harm_9009]
  omega

/-- Injectivity of `compute_spherical_harm_9009` on `Nat`. -/
theorem compute_spherical_harm_9009_injective {x y : Nat} (h : compute_spherical_harm_9009 x = compute_spherical_harm_9009 y) : x = y := by
  dsimp [compute_spherical_harm_9009] at h
  omega

/-- Factorization `compute_spherical_harm_9009 x = 9009 * (x + 1)`. -/
theorem compute_spherical_harm_9009_factor (x : Nat) : compute_spherical_harm_9009 x = 9009 * (x + 1) := by
  dsimp [compute_spherical_harm_9009]
  omega

/-- Divisibility: `9009` divides every value of `compute_spherical_harm_9009`. -/
theorem compute_spherical_harm_9009_dvd (x : Nat) : 9009 ∣ compute_spherical_harm_9009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_9009]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_9009_sum (x y : Nat) : compute_spherical_harm_9009 x + compute_spherical_harm_9009 y = (x + y) * 9009 + 18018 := by
  dsimp [compute_spherical_harm_9009]
  omega

#guard compute_spherical_harm_9009 0 == 9009
#guard compute_spherical_harm_9009 1 == 18018
#guard compute_spherical_harm_9009 2 == 27027
#eval compute_spherical_harm_9009 2
