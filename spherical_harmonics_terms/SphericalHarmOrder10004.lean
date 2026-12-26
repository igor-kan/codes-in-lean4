/-! # spherical harmonic radial component (order 10004)
Formal Lean 4 verification for `compute_spherical_harm_10004` in angular expansion.
-/

/-- Linear recurrence model `x * 10004 + 10004` for spherical harmonic radial component order 10004. -/
def compute_spherical_harm_10004 (x : Nat) : Nat :=
  x * 10004 + 10004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_10004_pos (x : Nat) : compute_spherical_harm_10004 x > 0 := by
  dsimp [compute_spherical_harm_10004]
  omega

/-- Base value at zero equals `10004`. -/
theorem compute_spherical_harm_10004_zero : compute_spherical_harm_10004 0 = 10004 := by
  simp [compute_spherical_harm_10004]

/-- Constant-step recurrence `compute_spherical_harm_10004 (x + 1) = compute_spherical_harm_10004 x + 10004`. -/
theorem compute_spherical_harm_10004_succ (x : Nat) : compute_spherical_harm_10004 (x + 1) = compute_spherical_harm_10004 x + 10004 := by
  dsimp [compute_spherical_harm_10004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_10004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_10004 x < compute_spherical_harm_10004 y := by
  dsimp [compute_spherical_harm_10004]
  omega

/-- Injectivity of `compute_spherical_harm_10004` on `Nat`. -/
theorem compute_spherical_harm_10004_injective {x y : Nat} (h : compute_spherical_harm_10004 x = compute_spherical_harm_10004 y) : x = y := by
  dsimp [compute_spherical_harm_10004] at h
  omega

/-- Factorization `compute_spherical_harm_10004 x = 10004 * (x + 1)`. -/
theorem compute_spherical_harm_10004_factor (x : Nat) : compute_spherical_harm_10004 x = 10004 * (x + 1) := by
  dsimp [compute_spherical_harm_10004]
  omega

/-- Divisibility: `10004` divides every value of `compute_spherical_harm_10004`. -/
theorem compute_spherical_harm_10004_dvd (x : Nat) : 10004 ∣ compute_spherical_harm_10004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_10004]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_10004_diff (x k : Nat) : compute_spherical_harm_10004 (x + k) - compute_spherical_harm_10004 x = k * 10004 := by
  dsimp [compute_spherical_harm_10004]
  omega

#guard compute_spherical_harm_10004 0 == 10004
#guard compute_spherical_harm_10004 1 == 20008
#guard compute_spherical_harm_10004 2 == 30012
#eval compute_spherical_harm_10004 2
