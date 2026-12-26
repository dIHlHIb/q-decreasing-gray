import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks14 : clockCover 14 [0, 1, 14, 27, 40, 53, 66, 79, 92] = true := by decide +kernel

end Gray
