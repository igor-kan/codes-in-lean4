/-! # spherical harmonic radial component (order 4029)
Formal Lean 4 verification for `compute_spherical_harm_4029` in angular expansion.
-/

/-- Linear recurrence model `x * 4029 + 4029` for spherical harmonic radial component order 4029. -/
def compute_spherical_harm_4029 (x : Nat) : Nat :=
  x * 4029 + 4029

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_4029_pos (x : Nat) : compute_spherical_harm_4029 x > 0 := by
  dsimp [compute_spherical_harm_4029]
  omega

/-- Base value at zero equals `4029`. -/
theorem compute_spherical_harm_4029_zero : compute_spherical_harm_4029 0 = 4029 := by
  simp [compute_spherical_harm_4029]

/-- Constant-step recurrence `compute_spherical_harm_4029 (x + 1) = compute_spherical_harm_4029 x + 4029`. -/
theorem compute_spherical_harm_4029_succ (x : Nat) : compute_spherical_harm_4029 (x + 1) = compute_spherical_harm_4029 x + 4029 := by
  dsimp [compute_spherical_harm_4029]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_4029_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_4029 x < compute_spherical_harm_4029 y := by
  dsimp [compute_spherical_harm_4029]
  omega

/-- Injectivity of `compute_spherical_harm_4029` on `Nat`. -/
theorem compute_spherical_harm_4029_injective {x y : Nat} (h : compute_spherical_harm_4029 x = compute_spherical_harm_4029 y) : x = y := by
  dsimp [compute_spherical_harm_4029] at h
  omega

/-- Factorization `compute_spherical_harm_4029 x = 4029 * (x + 1)`. -/
theorem compute_spherical_harm_4029_factor (x : Nat) : compute_spherical_harm_4029 x = 4029 * (x + 1) := by
  dsimp [compute_spherical_harm_4029]
  omega

/-- Divisibility: `4029` divides every value of `compute_spherical_harm_4029`. -/
theorem compute_spherical_harm_4029_dvd (x : Nat) : 4029 ∣ compute_spherical_harm_4029 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_4029]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_4029_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_4029 x ≤ compute_spherical_harm_4029 y := by
  dsimp [compute_spherical_harm_4029]
  omega

#guard compute_spherical_harm_4029 0 == 4029
#guard compute_spherical_harm_4029 1 == 8058
#guard compute_spherical_harm_4029 2 == 12087
#eval compute_spherical_harm_4029 2
