/-! # Chebyshev collocation node (order 512)
Formal Lean 4 verification for `compute_chebyshev_colloc_512` in spectral collocation.
-/

/-- Linear recurrence model `x * 512 + 512` for Chebyshev collocation node order 512. -/
def compute_chebyshev_colloc_512 (x : Nat) : Nat :=
  x * 512 + 512

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_512_pos (x : Nat) : compute_chebyshev_colloc_512 x > 0 := by
  dsimp [compute_chebyshev_colloc_512]
  omega

/-- Base value at zero equals `512`. -/
theorem compute_chebyshev_colloc_512_zero : compute_chebyshev_colloc_512 0 = 512 := by
  simp [compute_chebyshev_colloc_512]

/-- Constant-step recurrence `compute_chebyshev_colloc_512 (x + 1) = compute_chebyshev_colloc_512 x + 512`. -/
theorem compute_chebyshev_colloc_512_succ (x : Nat) : compute_chebyshev_colloc_512 (x + 1) = compute_chebyshev_colloc_512 x + 512 := by
  dsimp [compute_chebyshev_colloc_512]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_512_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_512 x < compute_chebyshev_colloc_512 y := by
  dsimp [compute_chebyshev_colloc_512]
  omega

/-- Injectivity of `compute_chebyshev_colloc_512` on `Nat`. -/
theorem compute_chebyshev_colloc_512_injective {x y : Nat} (h : compute_chebyshev_colloc_512 x = compute_chebyshev_colloc_512 y) : x = y := by
  dsimp [compute_chebyshev_colloc_512] at h
  omega

/-- Factorization `compute_chebyshev_colloc_512 x = 512 * (x + 1)`. -/
theorem compute_chebyshev_colloc_512_factor (x : Nat) : compute_chebyshev_colloc_512 x = 512 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_512]
  omega

/-- Divisibility: `512` divides every value of `compute_chebyshev_colloc_512`. -/
theorem compute_chebyshev_colloc_512_dvd (x : Nat) : 512 ∣ compute_chebyshev_colloc_512 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_512]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_512_diff (x k : Nat) : compute_chebyshev_colloc_512 (x + k) - compute_chebyshev_colloc_512 x = k * 512 := by
  dsimp [compute_chebyshev_colloc_512]
  omega

#guard compute_chebyshev_colloc_512 0 == 512
#guard compute_chebyshev_colloc_512 1 == 1024
#guard compute_chebyshev_colloc_512 2 == 1536
#eval compute_chebyshev_colloc_512 2
