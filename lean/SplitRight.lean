import SplitLeft
namespace Gray

theorem Split.right {P A B} (h : Split P A B) (Q : Lang) :
    Split (branch Q P) (pre true A) (branch Q B) := by
  constructor
  · rintro (_|⟨_|_,w⟩) <;> simp [branch, pre, h.1]
  · rintro _ ⟨w,rfl,hw⟩
    exact h.2 w hw

end Gray
