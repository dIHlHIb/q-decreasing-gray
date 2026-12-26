import Profiles
namespace Gray

def Extra48Rows : List Nat := [2698, 2699, 2865]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra48 : Extra48Rows.all samples = true := by decide +kernel

end Gray
