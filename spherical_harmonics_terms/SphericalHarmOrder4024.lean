/-! # spherical harmonic radial component (order 4024)
Formal Lean 4 verification for `compute_spherical_harm_4024` in angular expansion.
-/

/-- Linear recurrence model `x * 4024 + 4024` for spherical harmonic radial component order 4024. -/
def compute_spherical_harm_4024 (x : Nat) : Nat :=
  x * 4024 + 4024

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4024_pos (x : Nat) : compute_spherical_harm_4024 x > 0 := by
  dsimp [compute_spherical_harm_4024]
  omega

/-- Base value at zero equals `4024`. -/
theorem compute_spherical_harm_4024_zero : compute_spherical_harm_4024 0 = 4024 := by
  simp [compute_spherical_harm_4024]

/-- Constant-step recurrence `compute_spherical_harm_4024 (x + 1) = compute_spherical_harm_4024 x + 4024`. -/
theorem compute_spherical_harm_4024_succ (x : Nat) : compute_spherical_harm_4024 (x + 1) = compute_spherical_harm_4024 x + 4024 := by
  dsimp [compute_spherical_harm_4024]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4024_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4024 x < compute_spherical_harm_4024 y := by
  dsimp [compute_spherical_harm_4024]
  omega

/-- Injectivity of `compute_spherical_harm_4024` on `Nat`. -/
theorem compute_spherical_harm_4024_injective {x y : Nat} (h : compute_spherical_harm_4024 x = compute_spherical_harm_4024 y) : x = y := by
  dsimp [compute_spherical_harm_4024] at h
  omega

/-- Factorization `compute_spherical_harm_4024 x = 4024 * (x + 1)`. -/
theorem compute_spherical_harm_4024_factor (x : Nat) : compute_spherical_harm_4024 x = 4024 * (x + 1) := by
  dsimp [compute_spherical_harm_4024]
  omega

/-- Divisibility: `4024` divides every value of `compute_spherical_harm_4024`. -/
theorem compute_spherical_harm_4024_dvd (x : Nat) : 4024 ∣ compute_spherical_harm_4024 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4024]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_4024_diff (x k : Nat) : compute_spherical_harm_4024 (x + k) - compute_spherical_harm_4024 x = k * 4024 := by
  dsimp [compute_spherical_harm_4024]
  omega

#guard compute_spherical_harm_4024 0 == 4024
#guard compute_spherical_harm_4024 1 == 8048
#guard compute_spherical_harm_4024 2 == 12072
#eval compute_spherical_harm_4024 2
