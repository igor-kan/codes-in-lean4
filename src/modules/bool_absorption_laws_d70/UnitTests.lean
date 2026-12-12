namespace BoolAbsorbD70.UnitTests
theorem and_ground : (true && (true || false)) = true := rfl
theorem or_ground : (false || (false && true)) = false := rfl
theorem distrib_ground : (true && (false || true)) = ((true && false) || (true && true)) := rfl
end BoolAbsorbD70.UnitTests
