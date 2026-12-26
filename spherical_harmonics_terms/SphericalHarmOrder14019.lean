/-! # spherical harmonic radial component (order 14019)
Formal Lean 4 verification for `compute_spherical_harm_14019` in angular expansion.
-/

/-- Linear recurrence model `x * 14019 + 14019` for spherical harmonic radial component order 14019. -/
def compute_spherical_harm_14019 (x : Nat) : Nat :=
  x * 14019 + 14019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_14019_pos (x : Nat) : compute_spherical_harm_14019 x > 0 := by
  dsimp [compute_spherical_harm_14019]
  omega

/-- Base value at zero equals `14019`. -/
theorem compute_spherical_harm_14019_zero : compute_spherical_harm_14019 0 = 14019 := by
  simp [compute_spherical_harm_14019]

/-- Constant-step recurrence `compute_spherical_harm_14019 (x + 1) = compute_spherical_harm_14019 x + 14019`. -/
theorem compute_spherical_harm_14019_succ (x : Nat) : compute_spherical_harm_14019 (x + 1) = compute_spherical_harm_14019 x + 14019 := by
  dsimp [compute_spherical_harm_14019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_14019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_14019 x < compute_spherical_harm_14019 y := by
  dsimp [compute_spherical_harm_14019]
  omega

/-- Injectivity of `compute_spherical_harm_14019` on `Nat`. -/
theorem compute_spherical_harm_14019_injective {x y : Nat} (h : compute_spherical_harm_14019 x = compute_spherical_harm_14019 y) : x = y := by
  dsimp [compute_spherical_harm_14019] at h
  omega

/-- Factorization `compute_spherical_harm_14019 x = 14019 * (x + 1)`. -/
theorem compute_spherical_harm_14019_factor (x : Nat) : compute_spherical_harm_14019 x = 14019 * (x + 1) := by
  dsimp [compute_spherical_harm_14019]
  omega

/-- Divisibility: `14019` divides every value of `compute_spherical_harm_14019`. -/
theorem compute_spherical_harm_14019_dvd (x : Nat) : 14019 ∣ compute_spherical_harm_14019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_14019]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_14019_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_14019 x ≤ compute_spherical_harm_14019 y := by
  dsimp [compute_spherical_harm_14019]
  omega

#guard compute_spherical_harm_14019 0 == 14019
#guard compute_spherical_harm_14019 1 == 28038
#guard compute_spherical_harm_14019 2 == 42057
#eval compute_spherical_harm_14019 2
