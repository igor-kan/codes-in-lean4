/-! # spherical harmonic radial component (order 7004)
Formal Lean 4 verification for `compute_spherical_harm_7004` in angular expansion.
-/

/-- Linear recurrence model `x * 7004 + 7004` for spherical harmonic radial component order 7004. -/
def compute_spherical_harm_7004 (x : Nat) : Nat :=
  x * 7004 + 7004

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_7004_pos (x : Nat) : compute_spherical_harm_7004 x > 0 := by
  dsimp [compute_spherical_harm_7004]
  omega

/-- Base value at zero equals `7004`. -/
theorem compute_spherical_harm_7004_zero : compute_spherical_harm_7004 0 = 7004 := by
  simp [compute_spherical_harm_7004]

/-- Constant-step recurrence `compute_spherical_harm_7004 (x + 1) = compute_spherical_harm_7004 x + 7004`. -/
theorem compute_spherical_harm_7004_succ (x : Nat) : compute_spherical_harm_7004 (x + 1) = compute_spherical_harm_7004 x + 7004 := by
  dsimp [compute_spherical_harm_7004]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_7004_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_7004 x < compute_spherical_harm_7004 y := by
  dsimp [compute_spherical_harm_7004]
  omega

/-- Injectivity of `compute_spherical_harm_7004` on `Nat`. -/
theorem compute_spherical_harm_7004_injective {x y : Nat} (h : compute_spherical_harm_7004 x = compute_spherical_harm_7004 y) : x = y := by
  dsimp [compute_spherical_harm_7004] at h
  omega

/-- Factorization `compute_spherical_harm_7004 x = 7004 * (x + 1)`. -/
theorem compute_spherical_harm_7004_factor (x : Nat) : compute_spherical_harm_7004 x = 7004 * (x + 1) := by
  dsimp [compute_spherical_harm_7004]
  omega

/-- Divisibility: `7004` divides every value of `compute_spherical_harm_7004`. -/
theorem compute_spherical_harm_7004_dvd (x : Nat) : 7004 ∣ compute_spherical_harm_7004 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_7004]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_7004_diff (x k : Nat) : compute_spherical_harm_7004 (x + k) - compute_spherical_harm_7004 x = k * 7004 := by
  dsimp [compute_spherical_harm_7004]
  omega

#guard compute_spherical_harm_7004 0 == 7004
#guard compute_spherical_harm_7004 1 == 14008
#guard compute_spherical_harm_7004 2 == 21012
#eval compute_spherical_harm_7004 2
