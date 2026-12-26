/-! # spherical harmonic radial component (order 10019)
Formal Lean 4 verification for `compute_spherical_harm_10019` in angular expansion.
-/

/-- Linear recurrence model `x * 10019 + 10019` for spherical harmonic radial component order 10019. -/
def compute_spherical_harm_10019 (x : Nat) : Nat :=
  x * 10019 + 10019

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_10019_pos (x : Nat) : compute_spherical_harm_10019 x > 0 := by
  dsimp [compute_spherical_harm_10019]
  omega

/-- Base value at zero equals `10019`. -/
theorem compute_spherical_harm_10019_zero : compute_spherical_harm_10019 0 = 10019 := by
  simp [compute_spherical_harm_10019]

/-- Constant-step recurrence `compute_spherical_harm_10019 (x + 1) = compute_spherical_harm_10019 x + 10019`. -/
theorem compute_spherical_harm_10019_succ (x : Nat) : compute_spherical_harm_10019 (x + 1) = compute_spherical_harm_10019 x + 10019 := by
  dsimp [compute_spherical_harm_10019]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_10019_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_10019 x < compute_spherical_harm_10019 y := by
  dsimp [compute_spherical_harm_10019]
  omega

/-- Injectivity of `compute_spherical_harm_10019` on `Nat`. -/
theorem compute_spherical_harm_10019_injective {x y : Nat} (h : compute_spherical_harm_10019 x = compute_spherical_harm_10019 y) : x = y := by
  dsimp [compute_spherical_harm_10019] at h
  omega

/-- Factorization `compute_spherical_harm_10019 x = 10019 * (x + 1)`. -/
theorem compute_spherical_harm_10019_factor (x : Nat) : compute_spherical_harm_10019 x = 10019 * (x + 1) := by
  dsimp [compute_spherical_harm_10019]
  omega

/-- Divisibility: `10019` divides every value of `compute_spherical_harm_10019`. -/
theorem compute_spherical_harm_10019_dvd (x : Nat) : 10019 ∣ compute_spherical_harm_10019 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_10019]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_10019_diff (x k : Nat) : compute_spherical_harm_10019 (x + k) - compute_spherical_harm_10019 x = k * 10019 := by
  dsimp [compute_spherical_harm_10019]
  omega

#guard compute_spherical_harm_10019 0 == 10019
#guard compute_spherical_harm_10019 1 == 20038
#guard compute_spherical_harm_10019 2 == 30057
#eval compute_spherical_harm_10019 2
