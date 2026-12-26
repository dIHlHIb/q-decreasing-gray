import Profiles
namespace Gray

def Extra36Rows : List Nat := [2478, 2479, 2480]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra36 : Extra36Rows.all samples = true := by decide +kernel

end Gray
