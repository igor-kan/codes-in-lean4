/-! # spherical harmonic radial component (order 10009)
Formal Lean 4 verification for `compute_spherical_harm_10009` in angular expansion.
-/

/-- Linear recurrence model `x * 10009 + 10009` for spherical harmonic radial component order 10009. -/
def compute_spherical_harm_10009 (x : Nat) : Nat :=
  x * 10009 + 10009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_10009_pos (x : Nat) : compute_spherical_harm_10009 x > 0 := by
  dsimp [compute_spherical_harm_10009]
  omega

/-- Base value at zero equals `10009`. -/
theorem compute_spherical_harm_10009_zero : compute_spherical_harm_10009 0 = 10009 := by
  simp [compute_spherical_harm_10009]

/-- Constant-step recurrence `compute_spherical_harm_10009 (x + 1) = compute_spherical_harm_10009 x + 10009`. -/
theorem compute_spherical_harm_10009_succ (x : Nat) : compute_spherical_harm_10009 (x + 1) = compute_spherical_harm_10009 x + 10009 := by
  dsimp [compute_spherical_harm_10009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_10009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_10009 x < compute_spherical_harm_10009 y := by
  dsimp [compute_spherical_harm_10009]
  omega

/-- Injectivity of `compute_spherical_harm_10009` on `Nat`. -/
theorem compute_spherical_harm_10009_injective {x y : Nat} (h : compute_spherical_harm_10009 x = compute_spherical_harm_10009 y) : x = y := by
  dsimp [compute_spherical_harm_10009] at h
  omega

/-- Factorization `compute_spherical_harm_10009 x = 10009 * (x + 1)`. -/
theorem compute_spherical_harm_10009_factor (x : Nat) : compute_spherical_harm_10009 x = 10009 * (x + 1) := by
  dsimp [compute_spherical_harm_10009]
  omega

/-- Divisibility: `10009` divides every value of `compute_spherical_harm_10009`. -/
theorem compute_spherical_harm_10009_dvd (x : Nat) : 10009 ∣ compute_spherical_harm_10009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_10009]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_10009_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_10009 x ≤ compute_spherical_harm_10009 y := by
  dsimp [compute_spherical_harm_10009]
  omega

#guard compute_spherical_harm_10009 0 == 10009
#guard compute_spherical_harm_10009 1 == 20018
#guard compute_spherical_harm_10009 2 == 30027
#eval compute_spherical_harm_10009 2
