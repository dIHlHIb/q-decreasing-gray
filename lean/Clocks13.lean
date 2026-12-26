import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks13 : clockCover 13 [0, 1, 13, 25, 37, 49, 61, 73, 85] = true := by decide +kernel

end Gray
