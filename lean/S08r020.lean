import Many
namespace Gray

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem S08r020 : (List.range' 20 3).all (row many 8 8 [0, 1, 8, 15, 22, 29, 36, 43, 50]) = true := by decide +kernel

end Gray
