namespace BoolDM.Types
def nandOp (a b : Bool) : Bool := !(a && b)
def norOp (a b : Bool) : Bool := !(a || b)
def moduleSlug : String := "bool_demorgan_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end BoolDM.Types
