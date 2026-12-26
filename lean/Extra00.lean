import Profiles
namespace Gray

def Extra00Rows : List Nat := [2209, 2218, 2230]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra00 : Extra00Rows.all samples = true := by decide +kernel

end Gray
