import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks16 : clockCover 16 [0, 1, 16, 31, 46, 61, 76, 91, 106] = true := by decide +kernel

end Gray
