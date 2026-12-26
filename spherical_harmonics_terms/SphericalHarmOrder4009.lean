/-! # spherical harmonic radial component (order 4009)
Formal Lean 4 verification for `compute_spherical_harm_4009` in angular expansion.
-/

/-- Linear recurrence model `x * 4009 + 4009` for spherical harmonic radial component order 4009. -/
def compute_spherical_harm_4009 (x : Nat) : Nat :=
  x * 4009 + 4009

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4009_pos (x : Nat) : compute_spherical_harm_4009 x > 0 := by
  dsimp [compute_spherical_harm_4009]
  omega

/-- Base value at zero equals `4009`. -/
theorem compute_spherical_harm_4009_zero : compute_spherical_harm_4009 0 = 4009 := by
  simp [compute_spherical_harm_4009]

/-- Constant-step recurrence `compute_spherical_harm_4009 (x + 1) = compute_spherical_harm_4009 x + 4009`. -/
theorem compute_spherical_harm_4009_succ (x : Nat) : compute_spherical_harm_4009 (x + 1) = compute_spherical_harm_4009 x + 4009 := by
  dsimp [compute_spherical_harm_4009]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4009_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4009 x < compute_spherical_harm_4009 y := by
  dsimp [compute_spherical_harm_4009]
  omega

/-- Injectivity of `compute_spherical_harm_4009` on `Nat`. -/
theorem compute_spherical_harm_4009_injective {x y : Nat} (h : compute_spherical_harm_4009 x = compute_spherical_harm_4009 y) : x = y := by
  dsimp [compute_spherical_harm_4009] at h
  omega

/-- Factorization `compute_spherical_harm_4009 x = 4009 * (x + 1)`. -/
theorem compute_spherical_harm_4009_factor (x : Nat) : compute_spherical_harm_4009 x = 4009 * (x + 1) := by
  dsimp [compute_spherical_harm_4009]
  omega

/-- Divisibility: `4009` divides every value of `compute_spherical_harm_4009`. -/
theorem compute_spherical_harm_4009_dvd (x : Nat) : 4009 ∣ compute_spherical_harm_4009 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4009]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_4009_diff (x k : Nat) : compute_spherical_harm_4009 (x + k) - compute_spherical_harm_4009 x = k * 4009 := by
  dsimp [compute_spherical_harm_4009]
  omega

#guard compute_spherical_harm_4009 0 == 4009
#guard compute_spherical_harm_4009 1 == 8018
#guard compute_spherical_harm_4009 2 == 12027
#eval compute_spherical_harm_4009 2
