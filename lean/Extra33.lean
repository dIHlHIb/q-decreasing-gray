import Profiles
namespace Gray

def Extra33Rows : List Nat := [2467, 2468, 2477]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra33 : Extra33Rows.all samples = true := by decide +kernel

end Gray
