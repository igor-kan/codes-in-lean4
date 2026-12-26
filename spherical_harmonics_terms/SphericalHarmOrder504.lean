/-! # spherical harmonic radial component (order 504)
Formal Lean 4 verification for `compute_spherical_harm_504` in angular expansion.
-/

/-- Linear recurrence model `x * 504 + 504` for spherical harmonic radial component order 504. -/
def compute_spherical_harm_504 (x : Nat) : Nat :=
  x * 504 + 504

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_504_pos (x : Nat) : compute_spherical_harm_504 x > 0 := by
  dsimp [compute_spherical_harm_504]
  omega

/-- Base value at zero equals `504`. -/
theorem compute_spherical_harm_504_zero : compute_spherical_harm_504 0 = 504 := by
  simp [compute_spherical_harm_504]

/-- Constant-step recurrence `compute_spherical_harm_504 (x + 1) = compute_spherical_harm_504 x + 504`. -/
theorem compute_spherical_harm_504_succ (x : Nat) : compute_spherical_harm_504 (x + 1) = compute_spherical_harm_504 x + 504 := by
  dsimp [compute_spherical_harm_504]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_504_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_504 x < compute_spherical_harm_504 y := by
  dsimp [compute_spherical_harm_504]
  omega

/-- Injectivity of `compute_spherical_harm_504` on `Nat`. -/
theorem compute_spherical_harm_504_injective {x y : Nat} (h : compute_spherical_harm_504 x = compute_spherical_harm_504 y) : x = y := by
  dsimp [compute_spherical_harm_504] at h
  omega

/-- Factorization `compute_spherical_harm_504 x = 504 * (x + 1)`. -/
theorem compute_spherical_harm_504_factor (x : Nat) : compute_spherical_harm_504 x = 504 * (x + 1) := by
  dsimp [compute_spherical_harm_504]
  omega

/-- Divisibility: `504` divides every value of `compute_spherical_harm_504`. -/
theorem compute_spherical_harm_504_dvd (x : Nat) : 504 ∣ compute_spherical_harm_504 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_504]
  omega

/-- Two-point sum linearity. -/
theorem compute_spherical_harm_504_sum (x y : Nat) : compute_spherical_harm_504 x + compute_spherical_harm_504 y = (x + y) * 504 + 1008 := by
  dsimp [compute_spherical_harm_504]
  omega

#guard compute_spherical_harm_504 0 == 504
#guard compute_spherical_harm_504 1 == 1008
#guard compute_spherical_harm_504 2 == 1512
#eval compute_spherical_harm_504 2
