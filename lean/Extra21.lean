import Profiles
namespace Gray

def Extra21Rows : List Nat := [2275, 2281, 2282]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra21 : Extra21Rows.all samples = true := by decide +kernel

end Gray
