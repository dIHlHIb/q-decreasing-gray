import Pattern
namespace Gray

set_option maxHeartbeats 3000000
theorem Clocks05 : clockCover 5 [0, 1, 5, 9, 13, 17, 21, 25, 29] = true := by decide +kernel

end Gray
