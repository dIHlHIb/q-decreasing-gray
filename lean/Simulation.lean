import Long
namespace Gray

theorem simulation {L K : Nat} (hc : close L K) {h r s x y p u : Nat} (z : Bool)
    (hh : h ≤ 6) (hp : r%2 = s%2) (ht : min r (h+1) = min s (h+1))
    (hb : min p (h+1) = min u (h+1))
    (hr : Sync L K (r+1) (s+1) (h+1) (h+1)) (hx : Sync L K x y 0 (h+1)) :
    tree L h r z p x = tree K h s z u y := by
  induction h generalizing r s x y p u z with
  | zero =>
    cases r <;> cases s <;> try omega
    · rfl
    · simp only [tree, mark_eq z hp hr hx]
  | succ h ih =>
    cases r <;> cases s <;> try omega
    · rfl
    rename_i r s
    have hs : Sync L K (r+1) (s+1) (h+1) (h+1) := by
      intro d j hd hj
      simpa only [Nat.succ_sub_succ_eq_sub] using hr (d+1) j (by omega) (by omega)
    have hp2 : r%2 = s%2 := by clear ht hb; omega
    have ht2 : min r (h+1) = min s (h+1) := by clear hb; omega
    have hz : Sync L K ((if z then x else r+2)-(L-1))
        ((if z then y else s+2)-(K-1)) 0 (h+1) := by
      cases z
      · exact long hr
      · exact long hx
    have hz' : min ((if z then p else 0)+(L-2)) (h+1) =
        min ((if z then u else 0)+(K-2)) (h+1) := by
      unfold close at hc
      clear ht hp ht2 hp2; split <;> omega
    simp only [tree, mark_eq z hp hr hx, ih true (by omega) hp2 ht2 hz' hs hz]
    simp only [show (p ≤ 1) = (u ≤ 1) by exact propext (by omega)]
    have hpu : min (p-1) (h+1) = min (u-1) (h+1) := by clear ht hz' hp ht2 hp2; omega
    rw [ih (p := p-1) (u := u-1) false (by omega) hp2 ht2
        hpu hs (fun d j hd hj => hx d j hd (by omega))]

end Gray
