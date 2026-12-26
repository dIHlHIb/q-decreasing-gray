import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks04 : clockCover 4 [0, 1, 4, 7, 10, 13, 16, 19, 22] = true := by decide +kernel

end Gray
