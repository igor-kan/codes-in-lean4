/-! # spherical harmonic radial component (order 34)
Formal Lean 4 verification for `compute_spherical_harm_34` in angular expansion.
-/

/-- Linear recurrence model `x * 34 + 34` for spherical harmonic radial component order 34. -/
def compute_spherical_harm_34 (x : Nat) : Nat :=
  x * 34 + 34

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_34_pos (x : Nat) : compute_spherical_harm_34 x > 0 := by
  dsimp [compute_spherical_harm_34]
  omega

/-- Base value at zero equals `34`. -/
theorem compute_spherical_harm_34_zero : compute_spherical_harm_34 0 = 34 := by
  simp [compute_spherical_harm_34]

/-- Constant-step recurrence `compute_spherical_harm_34 (x + 1) = compute_spherical_harm_34 x + 34`. -/
theorem compute_spherical_harm_34_succ (x : Nat) : compute_spherical_harm_34 (x + 1) = compute_spherical_harm_34 x + 34 := by
  dsimp [compute_spherical_harm_34]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_34_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_34 x < compute_spherical_harm_34 y := by
  dsimp [compute_spherical_harm_34]
  omega

/-- Injectivity of `compute_spherical_harm_34` on `Nat`. -/
theorem compute_spherical_harm_34_injective {x y : Nat} (h : compute_spherical_harm_34 x = compute_spherical_harm_34 y) : x = y := by
  dsimp [compute_spherical_harm_34] at h
  omega

/-- Factorization `compute_spherical_harm_34 x = 34 * (x + 1)`. -/
theorem compute_spherical_harm_34_factor (x : Nat) : compute_spherical_harm_34 x = 34 * (x + 1) := by
  dsimp [compute_spherical_harm_34]
  omega

/-- Divisibility: `34` divides every value of `compute_spherical_harm_34`. -/
theorem compute_spherical_harm_34_dvd (x : Nat) : 34 ∣ compute_spherical_harm_34 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_34]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_34_sum (x y : Nat) : compute_spherical_harm_34 x + compute_spherical_harm_34 y = (x + y) * 34 + 68 := by
  dsimp [compute_spherical_harm_34]
  omega

#guard compute_spherical_harm_34 0 == 34
#guard compute_spherical_harm_34 1 == 68
#guard compute_spherical_harm_34 2 == 102
#eval compute_spherical_harm_34 2
