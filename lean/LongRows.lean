import Middle
namespace Gray

theorem long_rows {n r a : Nat} (ih : IH n) (hr : r = 2*a+3)
    (ha : 0 < a) (hn : r+3 ≤ n) (par : a%2 = 0) :
    Walk n (pairRows r) (X n r 1) (T n r) := by
  have full := ih (n-r) (by omega)
  obtain ⟨v,hv,tail⟩ := full.tail (ends_distinct (by omega))
  have heads := stripe_walk (d := r) (m := a+1) (by omega) (by omega)
    (by omega) (ih.head (by omega) (by omega))
  rw [ite_self] at heads
  have mid := (middle_walk ih hr ha (by omega) par tail).rev
  have last := tile_walk (j := 1) (by omega) (by omega) (by omega) tail
  have m := mid.weld last
    (fun d j w => (d = r ∧ 1 ≤ j ∧ j ≤ a+1 ∧ w ≠ A (n-r)) ∨
      (d = r-1 ∧ 1 ≤ j ∧ j ≤ a))
    (horizontal (d := r) (j := 1) (by omega) v).symm (by
      intro d j w _
      unfold middle tile
      by_cases hw : w = A (n-r) <;> simp [hw] <;> omega)
  apply heads.weld m _ (stamp_flip _ _ hv)
  intro d j w hw
  unfold Cell at hw
  unfold pairRows stripe
  by_cases e : w = A (n-r) <;> simp [e] <;> omega

end Gray
