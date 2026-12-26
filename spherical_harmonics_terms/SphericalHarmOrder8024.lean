/-! # spherical harmonic radial component (order 8024)
Formal Lean 4 verification for `compute_spherical_harm_8024` in angular expansion.
-/

/-- Linear recurrence model `x * 8024 + 8024` for spherical harmonic radial component order 8024. -/
def compute_spherical_harm_8024 (x : Nat) : Nat :=
  x * 8024 + 8024

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_8024_pos (x : Nat) : compute_spherical_harm_8024 x > 0 := by
  dsimp [compute_spherical_harm_8024]
  omega

/-- Base value at zero equals `8024`. -/
theorem compute_spherical_harm_8024_zero : compute_spherical_harm_8024 0 = 8024 := by
  simp [compute_spherical_harm_8024]

/-- Constant-step recurrence `compute_spherical_harm_8024 (x + 1) = compute_spherical_harm_8024 x + 8024`. -/
theorem compute_spherical_harm_8024_succ (x : Nat) : compute_spherical_harm_8024 (x + 1) = compute_spherical_harm_8024 x + 8024 := by
  dsimp [compute_spherical_harm_8024]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_8024_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_8024 x < compute_spherical_harm_8024 y := by
  dsimp [compute_spherical_harm_8024]
  omega

/-- Injectivity of `compute_spherical_harm_8024` on `Nat`. -/
theorem compute_spherical_harm_8024_injective {x y : Nat} (h : compute_spherical_harm_8024 x = compute_spherical_harm_8024 y) : x = y := by
  dsimp [compute_spherical_harm_8024] at h
  omega

/-- Factorization `compute_spherical_harm_8024 x = 8024 * (x + 1)`. -/
theorem compute_spherical_harm_8024_factor (x : Nat) : compute_spherical_harm_8024 x = 8024 * (x + 1) := by
  dsimp [compute_spherical_harm_8024]
  omega

/-- Divisibility: `8024` divides every value of `compute_spherical_harm_8024`. -/
theorem compute_spherical_harm_8024_dvd (x : Nat) : 8024 ∣ compute_spherical_harm_8024 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_8024]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_8024_sum (x y : Nat) : compute_spherical_harm_8024 x + compute_spherical_harm_8024 y = (x + y) * 8024 + 16048 := by
  dsimp [compute_spherical_harm_8024]
  omega

#guard compute_spherical_harm_8024 0 == 8024
#guard compute_spherical_harm_8024 1 == 16048
#guard compute_spherical_harm_8024 2 == 24072
#eval compute_spherical_harm_8024 2
