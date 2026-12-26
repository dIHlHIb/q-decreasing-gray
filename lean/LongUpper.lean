import ShortUpper
namespace Gray

def region (r : Nat) : Region := fun d _ _ => d = 0 ∨ r-1 ≤ d

theorem long_upper {n r a : Nat} (ih : IH n) (hr : r = 2*a+3)
    (par : a%2 = 0) (hs : r+4 ≤ n)
    (rec : Walk n (region (r+4)) (beginAt n (r+4)) (T n (r+4))) :
    Walk n (upper n r) (beginAt n r) (T n (r+4)) := by
  have link : Flip (T n (r+2)) (beginAt n (r+4)) := by
    unfold beginAt
    split
    · exact T_zero (by omega) (by omega) (by omega)
    · exact up_link (by omega) (by omega)
  rw [beginAt,if_neg (by omega)]
  apply (upper_pair ih hr (by omega) par).weld rec _ link
  intro d j w _
  unfold upper region pairRows
  omega

end Gray
