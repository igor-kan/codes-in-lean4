/-! # spherical harmonic radial component (order 9019)
Formal Lean 4 verification for `compute_spherical_harm_9019` in angular expansion.
-/

/-- Linear recurrence model `x * 9019 + 9019` for spherical harmonic radial component order 9019. -/
def compute_spherical_harm_9019 (x : Nat) : Nat :=
  x * 9019 + 9019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_9019_pos (x : Nat) : compute_spherical_harm_9019 x > 0 := by
  dsimp [compute_spherical_harm_9019]
  omega

/-- Base value at zero equals `9019`. -/
theorem compute_spherical_harm_9019_zero : compute_spherical_harm_9019 0 = 9019 := by
  simp [compute_spherical_harm_9019]

/-- Constant-step recurrence `compute_spherical_harm_9019 (x + 1) = compute_spherical_harm_9019 x + 9019`. -/
theorem compute_spherical_harm_9019_succ (x : Nat) : compute_spherical_harm_9019 (x + 1) = compute_spherical_harm_9019 x + 9019 := by
  dsimp [compute_spherical_harm_9019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_9019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_9019 x < compute_spherical_harm_9019 y := by
  dsimp [compute_spherical_harm_9019]
  omega

/-- Injectivity of `compute_spherical_harm_9019` on `Nat`. -/
theorem compute_spherical_harm_9019_injective {x y : Nat} (h : compute_spherical_harm_9019 x = compute_spherical_harm_9019 y) : x = y := by
  dsimp [compute_spherical_harm_9019] at h
  omega

/-- Factorization `compute_spherical_harm_9019 x = 9019 * (x + 1)`. -/
theorem compute_spherical_harm_9019_factor (x : Nat) : compute_spherical_harm_9019 x = 9019 * (x + 1) := by
  dsimp [compute_spherical_harm_9019]
  omega

/-- Divisibility: `9019` divides every value of `compute_spherical_harm_9019`. -/
theorem compute_spherical_harm_9019_dvd (x : Nat) : 9019 ∣ compute_spherical_harm_9019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_9019]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_9019_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_9019 x ≤ compute_spherical_harm_9019 y := by
  dsimp [compute_spherical_harm_9019]
  omega

#guard compute_spherical_harm_9019 0 == 9019
#guard compute_spherical_harm_9019 1 == 18038
#guard compute_spherical_harm_9019 2 == 27057
#eval compute_spherical_harm_9019 2
