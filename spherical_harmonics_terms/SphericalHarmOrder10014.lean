/-! # spherical harmonic radial component (order 10014)
Formal Lean 4 verification for `compute_spherical_harm_10014` in angular expansion.
-/

/-- Linear recurrence model `x * 10014 + 10014` for spherical harmonic radial component order 10014. -/
def compute_spherical_harm_10014 (x : Nat) : Nat :=
  x * 10014 + 10014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_10014_pos (x : Nat) : compute_spherical_harm_10014 x > 0 := by
  dsimp [compute_spherical_harm_10014]
  omega

/-- Base value at zero equals `10014`. -/
theorem compute_spherical_harm_10014_zero : compute_spherical_harm_10014 0 = 10014 := by
  simp [compute_spherical_harm_10014]

/-- Constant-step recurrence `compute_spherical_harm_10014 (x + 1) = compute_spherical_harm_10014 x + 10014`. -/
theorem compute_spherical_harm_10014_succ (x : Nat) : compute_spherical_harm_10014 (x + 1) = compute_spherical_harm_10014 x + 10014 := by
  dsimp [compute_spherical_harm_10014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_10014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_10014 x < compute_spherical_harm_10014 y := by
  dsimp [compute_spherical_harm_10014]
  omega

/-- Injectivity of `compute_spherical_harm_10014` on `Nat`. -/
theorem compute_spherical_harm_10014_injective {x y : Nat} (h : compute_spherical_harm_10014 x = compute_spherical_harm_10014 y) : x = y := by
  dsimp [compute_spherical_harm_10014] at h
  omega

/-- Factorization `compute_spherical_harm_10014 x = 10014 * (x + 1)`. -/
theorem compute_spherical_harm_10014_factor (x : Nat) : compute_spherical_harm_10014 x = 10014 * (x + 1) := by
  dsimp [compute_spherical_harm_10014]
  omega

/-- Divisibility: `10014` divides every value of `compute_spherical_harm_10014`. -/
theorem compute_spherical_harm_10014_dvd (x : Nat) : 10014 ∣ compute_spherical_harm_10014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_10014]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_10014_sum (x y : Nat) : compute_spherical_harm_10014 x + compute_spherical_harm_10014 y = (x + y) * 10014 + 20028 := by
  dsimp [compute_spherical_harm_10014]
  omega

#guard compute_spherical_harm_10014 0 == 10014
#guard compute_spherical_harm_10014 1 == 20028
#guard compute_spherical_harm_10014 2 == 30042
#eval compute_spherical_harm_10014 2
