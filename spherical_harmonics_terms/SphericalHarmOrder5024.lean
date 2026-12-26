/-! # spherical harmonic radial component (order 5024)
Formal Lean 4 verification for `compute_spherical_harm_5024` in angular expansion.
-/

/-- Linear recurrence model `x * 5024 + 5024` for spherical harmonic radial component order 5024. -/
def compute_spherical_harm_5024 (x : Nat) : Nat :=
  x * 5024 + 5024

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_5024_pos (x : Nat) : compute_spherical_harm_5024 x > 0 := by
  dsimp [compute_spherical_harm_5024]
  omega

/-- Base value at zero equals `5024`. -/
theorem compute_spherical_harm_5024_zero : compute_spherical_harm_5024 0 = 5024 := by
  simp [compute_spherical_harm_5024]

/-- Constant-step recurrence `compute_spherical_harm_5024 (x + 1) = compute_spherical_harm_5024 x + 5024`. -/
theorem compute_spherical_harm_5024_succ (x : Nat) : compute_spherical_harm_5024 (x + 1) = compute_spherical_harm_5024 x + 5024 := by
  dsimp [compute_spherical_harm_5024]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_5024_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_5024 x < compute_spherical_harm_5024 y := by
  dsimp [compute_spherical_harm_5024]
  omega

/-- Injectivity of `compute_spherical_harm_5024` on `Nat`. -/
theorem compute_spherical_harm_5024_injective {x y : Nat} (h : compute_spherical_harm_5024 x = compute_spherical_harm_5024 y) : x = y := by
  dsimp [compute_spherical_harm_5024] at h
  omega

/-- Factorization `compute_spherical_harm_5024 x = 5024 * (x + 1)`. -/
theorem compute_spherical_harm_5024_factor (x : Nat) : compute_spherical_harm_5024 x = 5024 * (x + 1) := by
  dsimp [compute_spherical_harm_5024]
  omega

/-- Divisibility: `5024` divides every value of `compute_spherical_harm_5024`. -/
theorem compute_spherical_harm_5024_dvd (x : Nat) : 5024 ∣ compute_spherical_harm_5024 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_5024]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_5024_diff (x k : Nat) : compute_spherical_harm_5024 (x + k) - compute_spherical_harm_5024 x = k * 5024 := by
  dsimp [compute_spherical_harm_5024]
  omega

#guard compute_spherical_harm_5024 0 == 5024
#guard compute_spherical_harm_5024 1 == 10048
#guard compute_spherical_harm_5024 2 == 15072
#eval compute_spherical_harm_5024 2
