/-! # spherical harmonic radial component (order 12009)
Formal Lean 4 verification for `compute_spherical_harm_12009` in angular expansion.
-/

/-- Linear recurrence model `x * 12009 + 12009` for spherical harmonic radial component order 12009. -/
def compute_spherical_harm_12009 (x : Nat) : Nat :=
  x * 12009 + 12009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_12009_pos (x : Nat) : compute_spherical_harm_12009 x > 0 := by
  dsimp [compute_spherical_harm_12009]
  omega

/-- Base value at zero equals `12009`. -/
theorem compute_spherical_harm_12009_zero : compute_spherical_harm_12009 0 = 12009 := by
  simp [compute_spherical_harm_12009]

/-- Constant-step recurrence `compute_spherical_harm_12009 (x + 1) = compute_spherical_harm_12009 x + 12009`. -/
theorem compute_spherical_harm_12009_succ (x : Nat) : compute_spherical_harm_12009 (x + 1) = compute_spherical_harm_12009 x + 12009 := by
  dsimp [compute_spherical_harm_12009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_12009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_12009 x < compute_spherical_harm_12009 y := by
  dsimp [compute_spherical_harm_12009]
  omega

/-- Injectivity of `compute_spherical_harm_12009` on `Nat`. -/
theorem compute_spherical_harm_12009_injective {x y : Nat} (h : compute_spherical_harm_12009 x = compute_spherical_harm_12009 y) : x = y := by
  dsimp [compute_spherical_harm_12009] at h
  omega

/-- Factorization `compute_spherical_harm_12009 x = 12009 * (x + 1)`. -/
theorem compute_spherical_harm_12009_factor (x : Nat) : compute_spherical_harm_12009 x = 12009 * (x + 1) := by
  dsimp [compute_spherical_harm_12009]
  omega

/-- Divisibility: `12009` divides every value of `compute_spherical_harm_12009`. -/
theorem compute_spherical_harm_12009_dvd (x : Nat) : 12009 ∣ compute_spherical_harm_12009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_12009]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_12009_diff (x k : Nat) : compute_spherical_harm_12009 (x + k) - compute_spherical_harm_12009 x = k * 12009 := by
  dsimp [compute_spherical_harm_12009]
  omega

#guard compute_spherical_harm_12009 0 == 12009
#guard compute_spherical_harm_12009 1 == 24018
#guard compute_spherical_harm_12009 2 == 36027
#eval compute_spherical_harm_12009 2
