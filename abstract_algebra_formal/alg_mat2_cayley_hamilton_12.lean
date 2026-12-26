/-! # alg_mat2_cayley_hamilton_12
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #12.
-/
structure Mat2_12 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_12 (x y : Mat2_12) : Mat2_12 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_12 (x : Mat2_12) : Int := x.a11 + x.a22
def mat2Det_12 (x : Mat2_12) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_12 : Mat2_12 := ⟨12, 4, 2, 14⟩

theorem mat2_12_trace_val : mat2Tr_12 sampleMat_12 = 26 := by decide
theorem mat2_12_det_val : mat2Det_12 sampleMat_12 = 160 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_12_cayley_hamilton :
    let m := sampleMat_12
    let m2 := mat2Mul_12 m m
    let tr := mat2Tr_12 m
    let dt := mat2Det_12 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
