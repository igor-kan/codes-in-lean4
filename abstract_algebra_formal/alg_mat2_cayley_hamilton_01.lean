/-! # alg_mat2_cayley_hamilton_01
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #1.
-/
structure Mat2_1 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_1 (x y : Mat2_1) : Mat2_1 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_1 (x : Mat2_1) : Int := x.a11 + x.a22
def mat2Det_1 (x : Mat2_1) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_1 : Mat2_1 := ⟨1, 3, 4, 3⟩

theorem mat2_1_trace_val : mat2Tr_1 sampleMat_1 = 4 := by decide
theorem mat2_1_det_val : mat2Det_1 sampleMat_1 = -9 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_1_cayley_hamilton :
    let m := sampleMat_1
    let m2 := mat2Mul_1 m m
    let tr := mat2Tr_1 m
    let dt := mat2Det_1 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
