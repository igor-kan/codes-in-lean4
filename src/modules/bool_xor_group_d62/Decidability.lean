namespace XorGroup.Decidability
inductive Parity where
  | even
  | odd
  deriving DecidableEq, Repr
def bxor : Bool -> Bool -> Bool
  | true, b => !b
  | false, b => b
def parityOf (p : Parity) : Bool :=
  match p with
  | .even => false
  | .odd => true
theorem parity_flip : bxor (parityOf .odd) (parityOf .even) = true := rfl
theorem parity_cancel : bxor (parityOf .odd) (parityOf .odd) = false := rfl
end XorGroup.Decidability
