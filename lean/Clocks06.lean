import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks06 : clockCover 6 [0, 1, 6, 11, 16, 21, 26, 31, 36] = true := by decide +kernel

end Gray
