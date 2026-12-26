/-! # alg_mat2_cayley_hamilton_06
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #6.
-/
structure Mat2_6 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_6 (x y : Mat2_6) : Mat2_6 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_6 (x : Mat2_6) : Int := x.a11 + x.a22
def mat2Det_6 (x : Mat2_6) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_6 : Mat2_6 := ⟨6, 6, 4, 8⟩

theorem mat2_6_trace_val : mat2Tr_6 sampleMat_6 = 14 := by decide
theorem mat2_6_det_val : mat2Det_6 sampleMat_6 = 24 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_6_cayley_hamilton :
    let m := sampleMat_6
    let m2 := mat2Mul_6 m m
    let tr := mat2Tr_6 m
    let dt := mat2Det_6 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
