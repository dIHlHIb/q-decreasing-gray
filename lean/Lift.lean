import ReadyTree
namespace Gray

theorem lift {L b : Nat} {T : Table} (hl : 4 ≤ L)
    (checks : ∀ r z p, Legal L z p → passes T b false (actual L r z p) = true)
    (n : Nat) : ∀ z p, Legal L z p → Solved T (tag 3 (actual L n z p)) (words L n z p) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro z p leg c hc
    have H := checks n z p leg
    unfold passes at H
    dsimp only at H
    have valid := List.all_eq_true.mp (Bool.and_eq_true_iff.mp H).2 c hc
    cases n with
    | zero =>
      change (c.1 == 0 && c.2.1 == 0) = true at valid
      simp at valid
      exact ⟨[],[],single [],valid.1.symm,valid.2.symm⟩
    | succ r =>
      change (c.2.2.any fun ps =>
        route T c.2.1 ps (pool 3 (actual L (r+1) z p)) c.1 true) = true at valid
      obtain ⟨ps,hps,e⟩ := List.any_eq_true.mp valid
      have ne : ps ≠ [] := by intro eq; subst ps; contradiction
      have ready := readyTree hl ih 3 (r+1) true z p leg (by omega) (by simp)
      obtain ⟨x,y,h,f,l⟩ := route_sound ps ne e ready (fun _ a => word_length a)
      exact ⟨x,y,h,(eq_of_beq f).symm,l⟩

end Gray
