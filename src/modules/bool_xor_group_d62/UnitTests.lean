namespace XorGroup.UnitTests
inductive Parity where
  | even
  | odd
  deriving DecidableEq, Repr
def bxor : Bool -> Bool -> Bool
  | true, b => !b
  | false, b => b
theorem xor_tt : bxor true true = false := rfl
theorem xor_tf : bxor true false = true := rfl
theorem xor_ft : bxor false true = true := rfl
theorem xor_ff : bxor false false = false := rfl
end XorGroup.UnitTests
