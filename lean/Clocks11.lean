import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks11 : clockCover 11 [0, 1, 11, 21, 31, 41, 51, 61, 71] = true := by decide +kernel

end Gray
