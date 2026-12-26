import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks10 : clockCover 10 [0, 1, 10, 19, 28, 37, 46, 55, 64] = true := by decide +kernel

end Gray
