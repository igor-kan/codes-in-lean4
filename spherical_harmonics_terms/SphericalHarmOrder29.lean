/-! # spherical harmonic radial component (order 29)
Formal Lean 4 verification for `compute_spherical_harm_29` in angular expansion.
-/

/-- Linear recurrence model `x * 29 + 29` for spherical harmonic radial component order 29. -/
def compute_spherical_harm_29 (x : Nat) : Nat :=
  x * 29 + 29

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_29_pos (x : Nat) : compute_spherical_harm_29 x > 0 := by
  dsimp [compute_spherical_harm_29]
  omega

/-- Base value at zero equals `29`. -/
theorem compute_spherical_harm_29_zero : compute_spherical_harm_29 0 = 29 := by
  simp [compute_spherical_harm_29]

/-- Constant-step recurrence `compute_spherical_harm_29 (x + 1) = compute_spherical_harm_29 x + 29`. -/
theorem compute_spherical_harm_29_succ (x : Nat) : compute_spherical_harm_29 (x + 1) = compute_spherical_harm_29 x + 29 := by
  dsimp [compute_spherical_harm_29]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_29_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_29 x < compute_spherical_harm_29 y := by
  dsimp [compute_spherical_harm_29]
  omega

/-- Injectivity of `compute_spherical_harm_29` on `Nat`. -/
theorem compute_spherical_harm_29_injective {x y : Nat} (h : compute_spherical_harm_29 x = compute_spherical_harm_29 y) : x = y := by
  dsimp [compute_spherical_harm_29] at h
  omega

/-- Factorization `compute_spherical_harm_29 x = 29 * (x + 1)`. -/
theorem compute_spherical_harm_29_factor (x : Nat) : compute_spherical_harm_29 x = 29 * (x + 1) := by
  dsimp [compute_spherical_harm_29]
  omega

/-- Divisibility: `29` divides every value of `compute_spherical_harm_29`. -/
theorem compute_spherical_harm_29_dvd (x : Nat) : 29 ∣ compute_spherical_harm_29 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_29]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_29_diff (x k : Nat) : compute_spherical_harm_29 (x + k) - compute_spherical_harm_29 x = k * 29 := by
  dsimp [compute_spherical_harm_29]
  omega

#guard compute_spherical_harm_29 0 == 29
#guard compute_spherical_harm_29 1 == 58
#guard compute_spherical_harm_29 2 == 87
#eval compute_spherical_harm_29 2
