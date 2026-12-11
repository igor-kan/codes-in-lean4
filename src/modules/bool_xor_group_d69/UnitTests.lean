namespace BoolXorD69.UnitTests
def bxor (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem xor_true_false : bxor true false = true := rfl
theorem xor_self_ground : bxor true true = false := rfl
theorem xor_false_false : bxor false false = false := rfl
end BoolXorD69.UnitTests
