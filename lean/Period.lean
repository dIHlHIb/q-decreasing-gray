import Shrink
namespace Gray

theorem period (L r : Nat) (h : 4 ≤ L) :
    ∃ s, s ≤ 9*L+6 ∧ r % 2 = s % 2 ∧ min r 7 = min s 7 ∧
      Sync L L (r+1) (s+1) 13 7 := by
  induction r using Nat.strongRecOn with
  | ind r ih =>
    by_cases hr : r ≤ 9*L+6
    · exact ⟨r, hr, rfl, rfl, fun _ _ _ _ => rfl⟩
    obtain ⟨s, hs, hp, hm, he⟩ := ih (r-2*L) (by omega)
    refine ⟨s, hs, by omega, by omega, ?_⟩
    intro d j hd hj
    rw [← he d j hd hj]
    have := Nat.mul_le_mul_right (L-1) hj
    unfold pulse
    conv => lhs; rw [show r+1-d-j*(L-1) = (r-2*L+1-d-j*(L-1))+L+L by omega,
      Nat.add_mod_right, Nat.add_mod_right]

end Gray
