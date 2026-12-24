namespace BoolXor24.Types
def xorOp (a b : Bool) : Bool := (a && !b) || (!a && b)
def moduleSlug : String := "bool_xor_laws_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end BoolXor24.Types
