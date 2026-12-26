/-! # spherical harmonic radial component (order 509)
Formal Lean 4 verification for `compute_spherical_harm_509` in angular expansion.
-/

/-- Linear recurrence model `x * 509 + 509` for spherical harmonic radial component order 509. -/
def compute_spherical_harm_509 (x : Nat) : Nat :=
  x * 509 + 509

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_509_pos (x : Nat) : compute_spherical_harm_509 x > 0 := by
  dsimp [compute_spherical_harm_509]
  omega

/-- Base value at zero equals `509`. -/
theorem compute_spherical_harm_509_zero : compute_spherical_harm_509 0 = 509 := by
  simp [compute_spherical_harm_509]

/-- Constant-step recurrence `compute_spherical_harm_509 (x + 1) = compute_spherical_harm_509 x + 509`. -/
theorem compute_spherical_harm_509_succ (x : Nat) : compute_spherical_harm_509 (x + 1) = compute_spherical_harm_509 x + 509 := by
  dsimp [compute_spherical_harm_509]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_509_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_509 x < compute_spherical_harm_509 y := by
  dsimp [compute_spherical_harm_509]
  omega

/-- Injectivity of `compute_spherical_harm_509` on `Nat`. -/
theorem compute_spherical_harm_509_injective {x y : Nat} (h : compute_spherical_harm_509 x = compute_spherical_harm_509 y) : x = y := by
  dsimp [compute_spherical_harm_509] at h
  omega

/-- Factorization `compute_spherical_harm_509 x = 509 * (x + 1)`. -/
theorem compute_spherical_harm_509_factor (x : Nat) : compute_spherical_harm_509 x = 509 * (x + 1) := by
  dsimp [compute_spherical_harm_509]
  omega

/-- Divisibility: `509` divides every value of `compute_spherical_harm_509`. -/
theorem compute_spherical_harm_509_dvd (x : Nat) : 509 ∣ compute_spherical_harm_509 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_509]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_509_diff (x k : Nat) : compute_spherical_harm_509 (x + k) - compute_spherical_harm_509 x = k * 509 := by
  dsimp [compute_spherical_harm_509]
  omega

#guard compute_spherical_harm_509 0 == 509
#guard compute_spherical_harm_509 1 == 1018
#guard compute_spherical_harm_509 2 == 1527
#eval compute_spherical_harm_509 2
