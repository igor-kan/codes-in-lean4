/-! # alg_mat2_cayley_hamilton_15
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #15.
-/
structure Mat2_15 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_15 (x y : Mat2_15) : Mat2_15 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_15 (x : Mat2_15) : Int := x.a11 + x.a22
def mat2Det_15 (x : Mat2_15) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_15 : Mat2_15 := ⟨15, 3, 1, 17⟩

theorem mat2_15_trace_val : mat2Tr_15 sampleMat_15 = 32 := by decide
theorem mat2_15_det_val : mat2Det_15 sampleMat_15 = 252 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_15_cayley_hamilton :
    let m := sampleMat_15
    let m2 := mat2Mul_15 m m
    let tr := mat2Tr_15 m
    let dt := mat2Det_15 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
