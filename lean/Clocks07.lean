import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks07 : clockCover 7 [0, 1, 7, 13, 19, 25, 31, 37, 43] = true := by decide +kernel

end Gray
