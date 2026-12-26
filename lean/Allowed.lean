import Conjecture
namespace Gray

theorem leadingZeros : Decreasing 2 [false,false,true,true,true] :=
  ((scan 2 (by decide) [false,false,true,true,true]).1 6 (by decide) |>.mp (by rfl)).2

end Gray
