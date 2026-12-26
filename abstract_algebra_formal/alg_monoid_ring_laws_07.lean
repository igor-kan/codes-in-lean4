/-! # alg_monoid_ring_laws_07
Abstract monoid, group, and ring homomorphism identities module #7.
-/
structure Grp_7 (α : Type) where
  one : α
  mul : α → α → α
  inv : α → α
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one

theorem grp_7_left_cancel {α : Type} (G : Grp_7 α) (a b c : α)
    (h : G.mul a b = G.mul a c) : b = c := by
  have h1 := congrArg (G.mul (G.inv a)) h
  rw [← G.mul_assoc, ← G.mul_assoc, G.inv_mul, G.one_mul, G.one_mul] at h1
  exact h1

theorem grp_7_inv_one {α : Type} (G : Grp_7 α) : G.inv G.one = G.one := by
  have h := G.inv_mul G.one
  rw [G.mul_one] at h
  exact h
