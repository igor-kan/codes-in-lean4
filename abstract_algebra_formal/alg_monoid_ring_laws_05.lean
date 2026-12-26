/-! # alg_monoid_ring_laws_05
Abstract monoid, group, and ring homomorphism identities module #5.
-/
structure Grp_5 (α : Type) where
  one : α
  mul : α → α → α
  inv : α → α
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one

theorem grp_5_left_cancel {α : Type} (G : Grp_5 α) (a b c : α)
    (h : G.mul a b = G.mul a c) : b = c := by
  have h1 := congrArg (G.mul (G.inv a)) h
  rw [← G.mul_assoc, ← G.mul_assoc, G.inv_mul, G.one_mul, G.one_mul] at h1
  exact h1

theorem grp_5_inv_one {α : Type} (G : Grp_5 α) : G.inv G.one = G.one := by
  have h := G.inv_mul G.one
  rw [G.mul_one] at h
  exact h
