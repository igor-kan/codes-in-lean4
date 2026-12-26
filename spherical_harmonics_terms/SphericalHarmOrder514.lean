/-! # spherical harmonic radial component (order 514)
Formal Lean 4 verification for `compute_spherical_harm_514` in angular expansion.
-/

/-- Linear recurrence model `x * 514 + 514` for spherical harmonic radial component order 514. -/
def compute_spherical_harm_514 (x : Nat) : Nat :=
  x * 514 + 514

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_514_pos (x : Nat) : compute_spherical_harm_514 x > 0 := by
  dsimp [compute_spherical_harm_514]
  omega

/-- Base value at zero equals `514`. -/
theorem compute_spherical_harm_514_zero : compute_spherical_harm_514 0 = 514 := by
  simp [compute_spherical_harm_514]

/-- Constant-step recurrence `compute_spherical_harm_514 (x + 1) = compute_spherical_harm_514 x + 514`. -/
theorem compute_spherical_harm_514_succ (x : Nat) : compute_spherical_harm_514 (x + 1) = compute_spherical_harm_514 x + 514 := by
  dsimp [compute_spherical_harm_514]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_514_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_514 x < compute_spherical_harm_514 y := by
  dsimp [compute_spherical_harm_514]
  omega

/-- Injectivity of `compute_spherical_harm_514` on `Nat`. -/
theorem compute_spherical_harm_514_injective {x y : Nat} (h : compute_spherical_harm_514 x = compute_spherical_harm_514 y) : x = y := by
  dsimp [compute_spherical_harm_514] at h
  omega

/-- Factorization `compute_spherical_harm_514 x = 514 * (x + 1)`. -/
theorem compute_spherical_harm_514_factor (x : Nat) : compute_spherical_harm_514 x = 514 * (x + 1) := by
  dsimp [compute_spherical_harm_514]
  omega

/-- Divisibility: `514` divides every value of `compute_spherical_harm_514`. -/
theorem compute_spherical_harm_514_dvd (x : Nat) : 514 ∣ compute_spherical_harm_514 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_514]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_514_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_514 x ≤ compute_spherical_harm_514 y := by
  dsimp [compute_spherical_harm_514]
  omega

#guard compute_spherical_harm_514 0 == 514
#guard compute_spherical_harm_514 1 == 1028
#guard compute_spherical_harm_514 2 == 1542
#eval compute_spherical_harm_514 2
