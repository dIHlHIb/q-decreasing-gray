import Profiles
namespace Gray

def Extra30Rows : List Nat := [2456, 2457, 2466]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra30 : Extra30Rows.all samples = true := by decide +kernel

end Gray
