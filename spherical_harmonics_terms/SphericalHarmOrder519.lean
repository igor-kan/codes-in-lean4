/-! # spherical harmonic radial component (order 519)
Formal Lean 4 verification for `compute_spherical_harm_519` in angular expansion.
-/

/-- Linear recurrence model `x * 519 + 519` for spherical harmonic radial component order 519. -/
def compute_spherical_harm_519 (x : Nat) : Nat :=
  x * 519 + 519

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_519_pos (x : Nat) : compute_spherical_harm_519 x > 0 := by
  dsimp [compute_spherical_harm_519]
  omega

/-- Base value at zero equals `519`. -/
theorem compute_spherical_harm_519_zero : compute_spherical_harm_519 0 = 519 := by
  simp [compute_spherical_harm_519]

/-- Constant-step recurrence `compute_spherical_harm_519 (x + 1) = compute_spherical_harm_519 x + 519`. -/
theorem compute_spherical_harm_519_succ (x : Nat) : compute_spherical_harm_519 (x + 1) = compute_spherical_harm_519 x + 519 := by
  dsimp [compute_spherical_harm_519]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_519_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_519 x < compute_spherical_harm_519 y := by
  dsimp [compute_spherical_harm_519]
  omega

/-- Injectivity of `compute_spherical_harm_519` on `Nat`. -/
theorem compute_spherical_harm_519_injective {x y : Nat} (h : compute_spherical_harm_519 x = compute_spherical_harm_519 y) : x = y := by
  dsimp [compute_spherical_harm_519] at h
  omega

/-- Factorization `compute_spherical_harm_519 x = 519 * (x + 1)`. -/
theorem compute_spherical_harm_519_factor (x : Nat) : compute_spherical_harm_519 x = 519 * (x + 1) := by
  dsimp [compute_spherical_harm_519]
  omega

/-- Divisibility: `519` divides every value of `compute_spherical_harm_519`. -/
theorem compute_spherical_harm_519_dvd (x : Nat) : 519 ∣ compute_spherical_harm_519 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_519]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_519_sum (x y : Nat) : compute_spherical_harm_519 x + compute_spherical_harm_519 y = (x + y) * 519 + 1038 := by
  dsimp [compute_spherical_harm_519]
  omega

#guard compute_spherical_harm_519 0 == 519
#guard compute_spherical_harm_519 1 == 1038
#guard compute_spherical_harm_519 2 == 1557
#eval compute_spherical_harm_519 2
