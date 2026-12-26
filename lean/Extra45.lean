import Profiles
namespace Gray

def Extra45Rows : List Nat := [2686, 2687, 2697]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra45 : Extra45Rows.all samples = true := by decide +kernel

end Gray
