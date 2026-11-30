namespace DeMorgan.PropTests
inductive Gate where
  | andGate
  | orGate
  | notGate
  deriving DecidableEq, Repr
def band : Bool -> Bool -> Bool
  | true, b => b
  | false, _ => false
def bor : Bool -> Bool -> Bool
  | true, _ => true
  | false, b => b
def bnot : Bool -> Bool
  | true => false
  | false => true
theorem de_morgan_and (a b : Bool) : bnot (band a b) = bor (bnot a) (bnot b) := by
  cases a <;> cases b <;> rfl
theorem de_morgan_or (a b : Bool) : bnot (bor a b) = band (bnot a) (bnot b) := by
  cases a <;> cases b <;> rfl
theorem double_negation (a : Bool) : bnot (bnot a) = a := by cases a <;> rfl
theorem and_commutative (a b : Bool) : band a b = band b a := by cases a <;> cases b <;> rfl
end DeMorgan.PropTests
