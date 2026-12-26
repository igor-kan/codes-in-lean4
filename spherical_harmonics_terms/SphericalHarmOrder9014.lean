/-! # spherical harmonic radial component (order 9014)
Formal Lean 4 verification for `compute_spherical_harm_9014` in angular expansion.
-/

/-- Linear recurrence model `x * 9014 + 9014` for spherical harmonic radial component order 9014. -/
def compute_spherical_harm_9014 (x : Nat) : Nat :=
  x * 9014 + 9014

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_9014_pos (x : Nat) : compute_spherical_harm_9014 x > 0 := by
  dsimp [compute_spherical_harm_9014]
  omega

/-- Base value at zero equals `9014`. -/
theorem compute_spherical_harm_9014_zero : compute_spherical_harm_9014 0 = 9014 := by
  simp [compute_spherical_harm_9014]

/-- Constant-step recurrence `compute_spherical_harm_9014 (x + 1) = compute_spherical_harm_9014 x + 9014`. -/
theorem compute_spherical_harm_9014_succ (x : Nat) : compute_spherical_harm_9014 (x + 1) = compute_spherical_harm_9014 x + 9014 := by
  dsimp [compute_spherical_harm_9014]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_9014_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_9014 x < compute_spherical_harm_9014 y := by
  dsimp [compute_spherical_harm_9014]
  omega

/-- Injectivity of `compute_spherical_harm_9014` on `Nat`. -/
theorem compute_spherical_harm_9014_injective {x y : Nat} (h : compute_spherical_harm_9014 x = compute_spherical_harm_9014 y) : x = y := by
  dsimp [compute_spherical_harm_9014] at h
  omega

/-- Factorization `compute_spherical_harm_9014 x = 9014 * (x + 1)`. -/
theorem compute_spherical_harm_9014_factor (x : Nat) : compute_spherical_harm_9014 x = 9014 * (x + 1) := by
  dsimp [compute_spherical_harm_9014]
  omega

/-- Divisibility: `9014` divides every value of `compute_spherical_harm_9014`. -/
theorem compute_spherical_harm_9014_dvd (x : Nat) : 9014 ∣ compute_spherical_harm_9014 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_9014]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_9014_diff (x k : Nat) : compute_spherical_harm_9014 (x + k) - compute_spherical_harm_9014 x = k * 9014 := by
  dsimp [compute_spherical_harm_9014]
  omega

#guard compute_spherical_harm_9014 0 == 9014
#guard compute_spherical_harm_9014 1 == 18028
#guard compute_spherical_harm_9014 2 == 27042
#eval compute_spherical_harm_9014 2
