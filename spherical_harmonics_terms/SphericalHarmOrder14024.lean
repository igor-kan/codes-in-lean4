/-! # spherical harmonic radial component (order 14024)
Formal Lean 4 verification for `compute_spherical_harm_14024` in angular expansion.
-/

/-- Linear recurrence model `x * 14024 + 14024` for spherical harmonic radial component order 14024. -/
def compute_spherical_harm_14024 (x : Nat) : Nat :=
  x * 14024 + 14024

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_14024_pos (x : Nat) : compute_spherical_harm_14024 x > 0 := by
  dsimp [compute_spherical_harm_14024]
  omega

/-- Base value at zero equals `14024`. -/
theorem compute_spherical_harm_14024_zero : compute_spherical_harm_14024 0 = 14024 := by
  simp [compute_spherical_harm_14024]

/-- Constant-step recurrence `compute_spherical_harm_14024 (x + 1) = compute_spherical_harm_14024 x + 14024`. -/
theorem compute_spherical_harm_14024_succ (x : Nat) : compute_spherical_harm_14024 (x + 1) = compute_spherical_harm_14024 x + 14024 := by
  dsimp [compute_spherical_harm_14024]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_14024_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_14024 x < compute_spherical_harm_14024 y := by
  dsimp [compute_spherical_harm_14024]
  omega

/-- Injectivity of `compute_spherical_harm_14024` on `Nat`. -/
theorem compute_spherical_harm_14024_injective {x y : Nat} (h : compute_spherical_harm_14024 x = compute_spherical_harm_14024 y) : x = y := by
  dsimp [compute_spherical_harm_14024] at h
  omega

/-- Factorization `compute_spherical_harm_14024 x = 14024 * (x + 1)`. -/
theorem compute_spherical_harm_14024_factor (x : Nat) : compute_spherical_harm_14024 x = 14024 * (x + 1) := by
  dsimp [compute_spherical_harm_14024]
  omega

/-- Divisibility: `14024` divides every value of `compute_spherical_harm_14024`. -/
theorem compute_spherical_harm_14024_dvd (x : Nat) : 14024 ∣ compute_spherical_harm_14024 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_14024]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_14024_sum (x y : Nat) : compute_spherical_harm_14024 x + compute_spherical_harm_14024 y = (x + y) * 14024 + 28048 := by
  dsimp [compute_spherical_harm_14024]
  omega

#guard compute_spherical_harm_14024 0 == 14024
#guard compute_spherical_harm_14024 1 == 28048
#guard compute_spherical_harm_14024 2 == 42072
#eval compute_spherical_harm_14024 2
