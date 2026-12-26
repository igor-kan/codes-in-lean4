/-! # spherical harmonic radial component (order 39)
Formal Lean 4 verification for `compute_spherical_harm_39` in angular expansion.
-/

/-- Linear recurrence model `x * 39 + 39` for spherical harmonic radial component order 39. -/
def compute_spherical_harm_39 (x : Nat) : Nat :=
  x * 39 + 39

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_39_pos (x : Nat) : compute_spherical_harm_39 x > 0 := by
  dsimp [compute_spherical_harm_39]
  omega

/-- Base value at zero equals `39`. -/
theorem compute_spherical_harm_39_zero : compute_spherical_harm_39 0 = 39 := by
  simp [compute_spherical_harm_39]

/-- Constant-step recurrence `compute_spherical_harm_39 (x + 1) = compute_spherical_harm_39 x + 39`. -/
theorem compute_spherical_harm_39_succ (x : Nat) : compute_spherical_harm_39 (x + 1) = compute_spherical_harm_39 x + 39 := by
  dsimp [compute_spherical_harm_39]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_39_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_39 x < compute_spherical_harm_39 y := by
  dsimp [compute_spherical_harm_39]
  omega

/-- Injectivity of `compute_spherical_harm_39` on `Nat`. -/
theorem compute_spherical_harm_39_injective {x y : Nat} (h : compute_spherical_harm_39 x = compute_spherical_harm_39 y) : x = y := by
  dsimp [compute_spherical_harm_39] at h
  omega

/-- Factorization `compute_spherical_harm_39 x = 39 * (x + 1)`. -/
theorem compute_spherical_harm_39_factor (x : Nat) : compute_spherical_harm_39 x = 39 * (x + 1) := by
  dsimp [compute_spherical_harm_39]
  omega

/-- Divisibility: `39` divides every value of `compute_spherical_harm_39`. -/
theorem compute_spherical_harm_39_dvd (x : Nat) : 39 ∣ compute_spherical_harm_39 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_39]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_39_diff (x k : Nat) : compute_spherical_harm_39 (x + k) - compute_spherical_harm_39 x = k * 39 := by
  dsimp [compute_spherical_harm_39]
  omega

#guard compute_spherical_harm_39 0 == 39
#guard compute_spherical_harm_39 1 == 78
#guard compute_spherical_harm_39 2 == 117
#eval compute_spherical_harm_39 2
