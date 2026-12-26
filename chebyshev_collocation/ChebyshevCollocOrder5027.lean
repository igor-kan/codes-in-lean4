/-! # Chebyshev collocation node (order 5027)
Formal Lean 4 verification for `compute_chebyshev_colloc_5027` in spectral collocation.
-/

/-- Linear recurrence model `x * 5027 + 5027` for Chebyshev collocation node order 5027. -/
def compute_chebyshev_colloc_5027 (x : Nat) : Nat :=
  x * 5027 + 5027

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_5027_pos (x : Nat) : compute_chebyshev_colloc_5027 x > 0 := by
  dsimp [compute_chebyshev_colloc_5027]
  omega

/-- Base value at zero equals `5027`. -/
theorem compute_chebyshev_colloc_5027_zero : compute_chebyshev_colloc_5027 0 = 5027 := by
  simp [compute_chebyshev_colloc_5027]

/-- Constant-step recurrence `compute_chebyshev_colloc_5027 (x + 1) = compute_chebyshev_colloc_5027 x + 5027`. -/
theorem compute_chebyshev_colloc_5027_succ (x : Nat) : compute_chebyshev_colloc_5027 (x + 1) = compute_chebyshev_colloc_5027 x + 5027 := by
  dsimp [compute_chebyshev_colloc_5027]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_5027_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_5027 x < compute_chebyshev_colloc_5027 y := by
  dsimp [compute_chebyshev_colloc_5027]
  omega

/-- Injectivity of `compute_chebyshev_colloc_5027` on `Nat`. -/
theorem compute_chebyshev_colloc_5027_injective {x y : Nat} (h : compute_chebyshev_colloc_5027 x = compute_chebyshev_colloc_5027 y) : x = y := by
  dsimp [compute_chebyshev_colloc_5027] at h
  omega

/-- Factorization `compute_chebyshev_colloc_5027 x = 5027 * (x + 1)`. -/
theorem compute_chebyshev_colloc_5027_factor (x : Nat) : compute_chebyshev_colloc_5027 x = 5027 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_5027]
  omega

/-- Divisibility: `5027` divides every value of `compute_chebyshev_colloc_5027`. -/
theorem compute_chebyshev_colloc_5027_dvd (x : Nat) : 5027 ∣ compute_chebyshev_colloc_5027 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_5027]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_5027_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_5027 x ≤ compute_chebyshev_colloc_5027 y := by
  dsimp [compute_chebyshev_colloc_5027]
  omega

#guard compute_chebyshev_colloc_5027 0 == 5027
#guard compute_chebyshev_colloc_5027 1 == 10054
#guard compute_chebyshev_colloc_5027 2 == 15081
#eval compute_chebyshev_colloc_5027 2
