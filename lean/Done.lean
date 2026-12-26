import SplitRight
namespace Gray

theorem Ready.done {T top g P} (r : Ready T top g P) (h : g.done = true) :
    ∀ w, ¬ P w := by
  induction r with
  | empty => simp
  | tip => contradiction
  | node _ _ _ l r =>
    obtain ⟨ha,hb⟩ := Bool.and_eq_true_iff.mp h
    rintro (_|⟨_|_,w⟩) <;> simp [branch, l ha, r hb]

end Gray
