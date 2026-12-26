/-! # spherical harmonic radial component (order 14)
Formal Lean 4 verification for `compute_spherical_harm_14` in angular expansion.
-/

/-- Linear recurrence model `x * 14 + 14` for spherical harmonic radial component order 14. -/
def compute_spherical_harm_14 (x : Nat) : Nat :=
  x * 14 + 14

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_14_pos (x : Nat) : compute_spherical_harm_14 x > 0 := by
  dsimp [compute_spherical_harm_14]
  omega

/-- Base value at zero equals `14`. -/
theorem compute_spherical_harm_14_zero : compute_spherical_harm_14 0 = 14 := by
  simp [compute_spherical_harm_14]

/-- Constant-step recurrence `compute_spherical_harm_14 (x + 1) = compute_spherical_harm_14 x + 14`. -/
theorem compute_spherical_harm_14_succ (x : Nat) : compute_spherical_harm_14 (x + 1) = compute_spherical_harm_14 x + 14 := by
  dsimp [compute_spherical_harm_14]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_14_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_14 x < compute_spherical_harm_14 y := by
  dsimp [compute_spherical_harm_14]
  omega

/-- Injectivity of `compute_spherical_harm_14` on `Nat`. -/
theorem compute_spherical_harm_14_injective {x y : Nat} (h : compute_spherical_harm_14 x = compute_spherical_harm_14 y) : x = y := by
  dsimp [compute_spherical_harm_14] at h
  omega

/-- Factorization `compute_spherical_harm_14 x = 14 * (x + 1)`. -/
theorem compute_spherical_harm_14_factor (x : Nat) : compute_spherical_harm_14 x = 14 * (x + 1) := by
  dsimp [compute_spherical_harm_14]
  omega

/-- Divisibility: `14` divides every value of `compute_spherical_harm_14`. -/
theorem compute_spherical_harm_14_dvd (x : Nat) : 14 ∣ compute_spherical_harm_14 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_14]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_14_diff (x k : Nat) : compute_spherical_harm_14 (x + k) - compute_spherical_harm_14 x = k * 14 := by
  dsimp [compute_spherical_harm_14]
  omega

#guard compute_spherical_harm_14 0 == 14
#guard compute_spherical_harm_14 1 == 28
#guard compute_spherical_harm_14 2 == 42
#eval compute_spherical_harm_14 2
