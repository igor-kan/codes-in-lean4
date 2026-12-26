/-! # spherical harmonic radial component (order 12014)
Formal Lean 4 verification for `compute_spherical_harm_12014` in angular expansion.
-/

/-- Linear recurrence model `x * 12014 + 12014` for spherical harmonic radial component order 12014. -/
def compute_spherical_harm_12014 (x : Nat) : Nat :=
  x * 12014 + 12014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_12014_pos (x : Nat) : compute_spherical_harm_12014 x > 0 := by
  dsimp [compute_spherical_harm_12014]
  omega

/-- Base value at zero equals `12014`. -/
theorem compute_spherical_harm_12014_zero : compute_spherical_harm_12014 0 = 12014 := by
  simp [compute_spherical_harm_12014]

/-- Constant-step recurrence `compute_spherical_harm_12014 (x + 1) = compute_spherical_harm_12014 x + 12014`. -/
theorem compute_spherical_harm_12014_succ (x : Nat) : compute_spherical_harm_12014 (x + 1) = compute_spherical_harm_12014 x + 12014 := by
  dsimp [compute_spherical_harm_12014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_12014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_12014 x < compute_spherical_harm_12014 y := by
  dsimp [compute_spherical_harm_12014]
  omega

/-- Injectivity of `compute_spherical_harm_12014` on `Nat`. -/
theorem compute_spherical_harm_12014_injective {x y : Nat} (h : compute_spherical_harm_12014 x = compute_spherical_harm_12014 y) : x = y := by
  dsimp [compute_spherical_harm_12014] at h
  omega

/-- Factorization `compute_spherical_harm_12014 x = 12014 * (x + 1)`. -/
theorem compute_spherical_harm_12014_factor (x : Nat) : compute_spherical_harm_12014 x = 12014 * (x + 1) := by
  dsimp [compute_spherical_harm_12014]
  omega

/-- Divisibility: `12014` divides every value of `compute_spherical_harm_12014`. -/
theorem compute_spherical_harm_12014_dvd (x : Nat) : 12014 ∣ compute_spherical_harm_12014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_12014]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_12014_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_12014 x ≤ compute_spherical_harm_12014 y := by
  dsimp [compute_spherical_harm_12014]
  omega

#guard compute_spherical_harm_12014 0 == 12014
#guard compute_spherical_harm_12014 1 == 24028
#guard compute_spherical_harm_12014 2 == 36042
#eval compute_spherical_harm_12014 2
