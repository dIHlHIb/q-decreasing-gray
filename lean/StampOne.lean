import Zadd
namespace Gray

theorem stamp_one (d : Nat) (v : Word) : stamp d 1 v = Z (d-1) ++ true::v := by
  rw [stamp,List.append_assoc]
  rfl

end Gray
