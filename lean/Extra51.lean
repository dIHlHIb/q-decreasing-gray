import Profiles
namespace Gray

def Extra51Rows : List Nat := [2878, 2891, 2892]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra51 : Extra51Rows.all samples = true := by decide +kernel

end Gray
