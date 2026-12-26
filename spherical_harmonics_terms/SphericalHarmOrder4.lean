/-! # spherical harmonic radial component (order 4)
Formal Lean 4 verification for `compute_spherical_harm_4` in angular expansion.
-/

/-- Linear recurrence model `x * 4 + 4` for spherical harmonic radial component order 4. -/
def compute_spherical_harm_4 (x : Nat) : Nat :=
  x * 4 + 4

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4_pos (x : Nat) : compute_spherical_harm_4 x > 0 := by
  dsimp [compute_spherical_harm_4]
  omega

/-- Base value at zero equals `4`. -/
theorem compute_spherical_harm_4_zero : compute_spherical_harm_4 0 = 4 := by
  simp [compute_spherical_harm_4]

/-- Constant-step recurrence `compute_spherical_harm_4 (x + 1) = compute_spherical_harm_4 x + 4`. -/
theorem compute_spherical_harm_4_succ (x : Nat) : compute_spherical_harm_4 (x + 1) = compute_spherical_harm_4 x + 4 := by
  dsimp [compute_spherical_harm_4]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4 x < compute_spherical_harm_4 y := by
  dsimp [compute_spherical_harm_4]
  omega

/-- Injectivity of `compute_spherical_harm_4` on `Nat`. -/
theorem compute_spherical_harm_4_injective {x y : Nat} (h : compute_spherical_harm_4 x = compute_spherical_harm_4 y) : x = y := by
  dsimp [compute_spherical_harm_4] at h
  omega

/-- Factorization `compute_spherical_harm_4 x = 4 * (x + 1)`. -/
theorem compute_spherical_harm_4_factor (x : Nat) : compute_spherical_harm_4 x = 4 * (x + 1) := by
  dsimp [compute_spherical_harm_4]
  omega

/-- Divisibility: `4` divides every value of `compute_spherical_harm_4`. -/
theorem compute_spherical_harm_4_dvd (x : Nat) : 4 ∣ compute_spherical_harm_4 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_4_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_4 x ≤ compute_spherical_harm_4 y := by
  dsimp [compute_spherical_harm_4]
  omega

#guard compute_spherical_harm_4 0 == 4
#guard compute_spherical_harm_4 1 == 8
#guard compute_spherical_harm_4 2 == 12
#eval compute_spherical_harm_4 2
