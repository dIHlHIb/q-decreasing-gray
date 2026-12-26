import Mark
namespace Gray

theorem long {L K x y a b : Nat} (h : Sync L K x y a (b+1)) :
    Sync L K (x-(L-1)) (y-(K-1)) 0 b := by
  intro d j hd hj
  obtain rfl : d = 0 := by omega
  have e := h 0 (j+1) (by omega) (by omega)
  simpa only [Nat.sub_zero, Nat.succ_mul, Nat.sub_sub, Nat.add_comm (L-1),
    Nat.add_comm (K-1)] using e

end Gray
