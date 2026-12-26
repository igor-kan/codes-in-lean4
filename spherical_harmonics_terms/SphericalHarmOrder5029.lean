/-! # spherical harmonic radial component (order 5029)
Formal Lean 4 verification for `compute_spherical_harm_5029` in angular expansion.
-/

/-- Linear recurrence model `x * 5029 + 5029` for spherical harmonic radial component order 5029. -/
def compute_spherical_harm_5029 (x : Nat) : Nat :=
  x * 5029 + 5029

/-- Positivity for every natural input. -/
theorem compute_spherical_harm_5029_pos (x : Nat) : compute_spherical_harm_5029 x > 0 := by
  dsimp [compute_spherical_harm_5029]
  omega

/-- Base value at zero equals `5029`. -/
theorem compute_spherical_harm_5029_zero : compute_spherical_harm_5029 0 = 5029 := by
  simp [compute_spherical_harm_5029]

/-- Constant-step recurrence `compute_spherical_harm_5029 (x + 1) = compute_spherical_harm_5029 x + 5029`. -/
theorem compute_spherical_harm_5029_succ (x : Nat) : compute_spherical_harm_5029 (x + 1) = compute_spherical_harm_5029 x + 5029 := by
  dsimp [compute_spherical_harm_5029]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_spherical_harm_5029_strict_mono {x y : Nat} (h : x < y) : compute_spherical_harm_5029 x < compute_spherical_harm_5029 y := by
  dsimp [compute_spherical_harm_5029]
  omega

/-- Injectivity of `compute_spherical_harm_5029` on `Nat`. -/
theorem compute_spherical_harm_5029_injective {x y : Nat} (h : compute_spherical_harm_5029 x = compute_spherical_harm_5029 y) : x = y := by
  dsimp [compute_spherical_harm_5029] at h
  omega

/-- Factorization `compute_spherical_harm_5029 x = 5029 * (x + 1)`. -/
theorem compute_spherical_harm_5029_factor (x : Nat) : compute_spherical_harm_5029 x = 5029 * (x + 1) := by
  dsimp [compute_spherical_harm_5029]
  omega

/-- Divisibility: `5029` divides every value of `compute_spherical_harm_5029`. -/
theorem compute_spherical_harm_5029_dvd (x : Nat) : 5029 ∣ compute_spherical_harm_5029 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_spherical_harm_5029]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_spherical_harm_5029_mono {x y : Nat} (h : x ≤ y) : compute_spherical_harm_5029 x ≤ compute_spherical_harm_5029 y := by
  dsimp [compute_spherical_harm_5029]
  omega

#guard compute_spherical_harm_5029 0 == 5029
#guard compute_spherical_harm_5029 1 == 10058
#guard compute_spherical_harm_5029 2 == 15087
#eval compute_spherical_harm_5029 2
