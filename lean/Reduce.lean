import Simulation
namespace Gray

theorem reduce (L r : Nat) (h : 4 ≤ L) :
    let K := smallPeriod L
    ∃ s, s ≤ 9*K+6 ∧ r%2 = s%2 ∧ min r 7 = min s 7 ∧ Sync L K (r+1) (s+1) 7 7 := by
  unfold smallPeriod
  by_cases H : L ≤ 18
  · rw [if_pos H]
    obtain ⟨s,hs,hp,ht,hr⟩ := period L r h
    exact ⟨s, hs, hp, ht, fun d j hd hj => hr d j (by omega) hj⟩
  · rw [if_neg H]
    obtain ⟨s,hp,ht,hr⟩ := shrink L (18-L%2) r (by omega) (by omega) (by omega)
    obtain ⟨t,hs,hp',ht',hr'⟩ := period (18-L%2) s (by omega)
    exact ⟨t, hs, hp.trans hp', ht.trans ht',
      fun d j hd hj => (hr d j hd hj).trans (hr' d j (by omega) hj)⟩

end Gray
