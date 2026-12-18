namespace BoolXorD71.UnitTests
def xorB (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem xor_tf : xorB true false = true := rfl
theorem xor_ff : xorB false false = false := rfl
theorem xor_tt : xorB true true = false := rfl
end BoolXorD71.UnitTests
