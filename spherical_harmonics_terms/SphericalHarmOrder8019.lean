/-! # spherical harmonic radial component (order 8019)
Formal Lean 4 verification for `compute_spherical_harm_8019` in angular expansion.
-/

/-- Linear recurrence model `x * 8019 + 8019` for spherical harmonic radial component order 8019. -/
def compute_spherical_harm_8019 (x : Nat) : Nat :=
  x * 8019 + 8019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_8019_pos (x : Nat) : compute_spherical_harm_8019 x > 0 := by
  dsimp [compute_spherical_harm_8019]
  omega

/-- Base value at zero equals `8019`. -/
theorem compute_spherical_harm_8019_zero : compute_spherical_harm_8019 0 = 8019 := by
  simp [compute_spherical_harm_8019]

/-- Constant-step recurrence `compute_spherical_harm_8019 (x + 1) = compute_spherical_harm_8019 x + 8019`. -/
theorem compute_spherical_harm_8019_succ (x : Nat) : compute_spherical_harm_8019 (x + 1) = compute_spherical_harm_8019 x + 8019 := by
  dsimp [compute_spherical_harm_8019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_8019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_8019 x < compute_spherical_harm_8019 y := by
  dsimp [compute_spherical_harm_8019]
  omega

/-- Injectivity of `compute_spherical_harm_8019` on `Nat`. -/
theorem compute_spherical_harm_8019_injective {x y : Nat} (h : compute_spherical_harm_8019 x = compute_spherical_harm_8019 y) : x = y := by
  dsimp [compute_spherical_harm_8019] at h
  omega

/-- Factorization `compute_spherical_harm_8019 x = 8019 * (x + 1)`. -/
theorem compute_spherical_harm_8019_factor (x : Nat) : compute_spherical_harm_8019 x = 8019 * (x + 1) := by
  dsimp [compute_spherical_harm_8019]
  omega

/-- Divisibility: `8019` divides every value of `compute_spherical_harm_8019`. -/
theorem compute_spherical_harm_8019_dvd (x : Nat) : 8019 ∣ compute_spherical_harm_8019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_8019]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_8019_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_8019 x ≤ compute_spherical_harm_8019 y := by
  dsimp [compute_spherical_harm_8019]
  omega

#guard compute_spherical_harm_8019 0 == 8019
#guard compute_spherical_harm_8019 1 == 16038
#guard compute_spherical_harm_8019 2 == 24057
#eval compute_spherical_harm_8019 2
