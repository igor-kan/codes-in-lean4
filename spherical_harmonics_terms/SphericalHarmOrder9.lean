/-! # spherical harmonic radial component (order 9)
Formal Lean 4 verification for `compute_spherical_harm_9` in angular expansion.
-/

/-- Linear recurrence model `x * 9 + 9` for spherical harmonic radial component order 9. -/
def compute_spherical_harm_9 (x : Nat) : Nat :=
  x * 9 + 9

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_9_pos (x : Nat) : compute_spherical_harm_9 x > 0 := by
  dsimp [compute_spherical_harm_9]
  omega

/-- Base value at zero equals `9`. -/
theorem compute_spherical_harm_9_zero : compute_spherical_harm_9 0 = 9 := by
  simp [compute_spherical_harm_9]

/-- Constant-step recurrence `compute_spherical_harm_9 (x + 1) = compute_spherical_harm_9 x + 9`. -/
theorem compute_spherical_harm_9_succ (x : Nat) : compute_spherical_harm_9 (x + 1) = compute_spherical_harm_9 x + 9 := by
  dsimp [compute_spherical_harm_9]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_9_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_9 x < compute_spherical_harm_9 y := by
  dsimp [compute_spherical_harm_9]
  omega

/-- Injectivity of `compute_spherical_harm_9` on `Nat`. -/
theorem compute_spherical_harm_9_injective {x y : Nat} (h : compute_spherical_harm_9 x = compute_spherical_harm_9 y) : x = y := by
  dsimp [compute_spherical_harm_9] at h
  omega

/-- Factorization `compute_spherical_harm_9 x = 9 * (x + 1)`. -/
theorem compute_spherical_harm_9_factor (x : Nat) : compute_spherical_harm_9 x = 9 * (x + 1) := by
  dsimp [compute_spherical_harm_9]
  omega

/-- Divisibility: `9` divides every value of `compute_spherical_harm_9`. -/
theorem compute_spherical_harm_9_dvd (x : Nat) : 9 ∣ compute_spherical_harm_9 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_9]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_spherical_harm_9_diff (x k : Nat) : compute_spherical_harm_9 (x + k) - compute_spherical_harm_9 x = k * 9 := by
  dsimp [compute_spherical_harm_9]
  omega

#guard compute_spherical_harm_9 0 == 9
#guard compute_spherical_harm_9 1 == 18
#guard compute_spherical_harm_9 2 == 27
#eval compute_spherical_harm_9 2
