/-! # spherical harmonic radial component (order 5009)
Formal Lean 4 verification for `compute_spherical_harm_5009` in angular expansion.
-/

/-- Linear recurrence model `x * 5009 + 5009` for spherical harmonic radial component order 5009. -/
def compute_spherical_harm_5009 (x : Nat) : Nat :=
  x * 5009 + 5009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_5009_pos (x : Nat) : compute_spherical_harm_5009 x > 0 := by
  dsimp [compute_spherical_harm_5009]
  omega

/-- Base value at zero equals `5009`. -/
theorem compute_spherical_harm_5009_zero : compute_spherical_harm_5009 0 = 5009 := by
  simp [compute_spherical_harm_5009]

/-- Constant-step recurrence `compute_spherical_harm_5009 (x + 1) = compute_spherical_harm_5009 x + 5009`. -/
theorem compute_spherical_harm_5009_succ (x : Nat) : compute_spherical_harm_5009 (x + 1) = compute_spherical_harm_5009 x + 5009 := by
  dsimp [compute_spherical_harm_5009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_5009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_5009 x < compute_spherical_harm_5009 y := by
  dsimp [compute_spherical_harm_5009]
  omega

/-- Injectivity of `compute_spherical_harm_5009` on `Nat`. -/
theorem compute_spherical_harm_5009_injective {x y : Nat} (h : compute_spherical_harm_5009 x = compute_spherical_harm_5009 y) : x = y := by
  dsimp [compute_spherical_harm_5009] at h
  omega

/-- Factorization `compute_spherical_harm_5009 x = 5009 * (x + 1)`. -/
theorem compute_spherical_harm_5009_factor (x : Nat) : compute_spherical_harm_5009 x = 5009 * (x + 1) := by
  dsimp [compute_spherical_harm_5009]
  omega

/-- Divisibility: `5009` divides every value of `compute_spherical_harm_5009`. -/
theorem compute_spherical_harm_5009_dvd (x : Nat) : 5009 ∣ compute_spherical_harm_5009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_5009]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_5009_diff (x k : Nat) : compute_spherical_harm_5009 (x + k) - compute_spherical_harm_5009 x = k * 5009 := by
  dsimp [compute_spherical_harm_5009]
  omega

#guard compute_spherical_harm_5009 0 == 5009
#guard compute_spherical_harm_5009 1 == 10018
#guard compute_spherical_harm_5009 2 == 15027
#eval compute_spherical_harm_5009 2
