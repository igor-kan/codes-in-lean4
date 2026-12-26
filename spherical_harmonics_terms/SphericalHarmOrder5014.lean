/-! # spherical harmonic radial component (order 5014)
Formal Lean 4 verification for `compute_spherical_harm_5014` in angular expansion.
-/

/-- Linear recurrence model `x * 5014 + 5014` for spherical harmonic radial component order 5014. -/
def compute_spherical_harm_5014 (x : Nat) : Nat :=
  x * 5014 + 5014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_5014_pos (x : Nat) : compute_spherical_harm_5014 x > 0 := by
  dsimp [compute_spherical_harm_5014]
  omega

/-- Base value at zero equals `5014`. -/
theorem compute_spherical_harm_5014_zero : compute_spherical_harm_5014 0 = 5014 := by
  simp [compute_spherical_harm_5014]

/-- Constant-step recurrence `compute_spherical_harm_5014 (x + 1) = compute_spherical_harm_5014 x + 5014`. -/
theorem compute_spherical_harm_5014_succ (x : Nat) : compute_spherical_harm_5014 (x + 1) = compute_spherical_harm_5014 x + 5014 := by
  dsimp [compute_spherical_harm_5014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_5014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_5014 x < compute_spherical_harm_5014 y := by
  dsimp [compute_spherical_harm_5014]
  omega

/-- Injectivity of `compute_spherical_harm_5014` on `Nat`. -/
theorem compute_spherical_harm_5014_injective {x y : Nat} (h : compute_spherical_harm_5014 x = compute_spherical_harm_5014 y) : x = y := by
  dsimp [compute_spherical_harm_5014] at h
  omega

/-- Factorization `compute_spherical_harm_5014 x = 5014 * (x + 1)`. -/
theorem compute_spherical_harm_5014_factor (x : Nat) : compute_spherical_harm_5014 x = 5014 * (x + 1) := by
  dsimp [compute_spherical_harm_5014]
  omega

/-- Divisibility: `5014` divides every value of `compute_spherical_harm_5014`. -/
theorem compute_spherical_harm_5014_dvd (x : Nat) : 5014 ∣ compute_spherical_harm_5014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_5014]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_5014_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_5014 x ≤ compute_spherical_harm_5014 y := by
  dsimp [compute_spherical_harm_5014]
  omega

#guard compute_spherical_harm_5014 0 == 5014
#guard compute_spherical_harm_5014 1 == 10028
#guard compute_spherical_harm_5014 2 == 15042
#eval compute_spherical_harm_5014 2
