import Profiles
namespace Gray

def Extra54Rows : List Nat := [3098, 3099, 3113]
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Extra54 : Extra54Rows.all samples = true := by decide +kernel

end Gray
