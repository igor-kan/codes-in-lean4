namespace BoolXorD69.Decidability
def bxor (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem bench_mixed : bxor (bxor true false) true = false := by decide
theorem bench_pair : bxor false true = true := by decide
end BoolXorD69.Decidability
