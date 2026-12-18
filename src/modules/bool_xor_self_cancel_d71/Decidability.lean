namespace BoolXorD71.Decidability
def xorB (a b : Bool) : Bool := (a && !b) || (!a && b)
def benchEval : Bool := xorB false true
theorem bench_eval : benchEval = true := rfl
theorem bench_cancel : xorB true true = false := rfl
end BoolXorD71.Decidability
