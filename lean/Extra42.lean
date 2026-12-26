import Profiles
namespace Gray

def Extra42Rows : List Nat := [2673, 2684, 2685]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra42 : Extra42Rows.all samples = true := by decide +kernel

end Gray
