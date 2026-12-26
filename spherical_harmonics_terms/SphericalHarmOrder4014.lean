/-! # spherical harmonic radial component (order 4014)
Formal Lean 4 verification for `compute_spherical_harm_4014` in angular expansion.
-/

/-- Linear recurrence model `x * 4014 + 4014` for spherical harmonic radial component order 4014. -/
def compute_spherical_harm_4014 (x : Nat) : Nat :=
  x * 4014 + 4014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4014_pos (x : Nat) : compute_spherical_harm_4014 x > 0 := by
  dsimp [compute_spherical_harm_4014]
  omega

/-- Base value at zero equals `4014`. -/
theorem compute_spherical_harm_4014_zero : compute_spherical_harm_4014 0 = 4014 := by
  simp [compute_spherical_harm_4014]

/-- Constant-step recurrence `compute_spherical_harm_4014 (x + 1) = compute_spherical_harm_4014 x + 4014`. -/
theorem compute_spherical_harm_4014_succ (x : Nat) : compute_spherical_harm_4014 (x + 1) = compute_spherical_harm_4014 x + 4014 := by
  dsimp [compute_spherical_harm_4014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4014 x < compute_spherical_harm_4014 y := by
  dsimp [compute_spherical_harm_4014]
  omega

/-- Injectivity of `compute_spherical_harm_4014` on `Nat`. -/
theorem compute_spherical_harm_4014_injective {x y : Nat} (h : compute_spherical_harm_4014 x = compute_spherical_harm_4014 y) : x = y := by
  dsimp [compute_spherical_harm_4014] at h
  omega

/-- Factorization `compute_spherical_harm_4014 x = 4014 * (x + 1)`. -/
theorem compute_spherical_harm_4014_factor (x : Nat) : compute_spherical_harm_4014 x = 4014 * (x + 1) := by
  dsimp [compute_spherical_harm_4014]
  omega

/-- Divisibility: `4014` divides every value of `compute_spherical_harm_4014`. -/
theorem compute_spherical_harm_4014_dvd (x : Nat) : 4014 ∣ compute_spherical_harm_4014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4014]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_4014_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_4014 x ≤ compute_spherical_harm_4014 y := by
  dsimp [compute_spherical_harm_4014]
  omega

#guard compute_spherical_harm_4014 0 == 4014
#guard compute_spherical_harm_4014 1 == 8028
#guard compute_spherical_harm_4014 2 == 12042
#eval compute_spherical_harm_4014 2
