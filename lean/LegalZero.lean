import Words
namespace Gray

theorem legalZero {L z p} (hl : 4 ≤ L) (h : Legal L z p) :
    Legal L true ((if z then p else 0)+(L-2)) := by
  refine ⟨by omega,fun _ => ?_⟩
  rw [Nat.add_mod_right]
  cases z
  · simp
  · exact h.2 rfl

end Gray
