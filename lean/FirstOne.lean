import CoreRows
namespace Gray

theorem first_one (w : Word) :
    w = Z w.length ∨ ∃ a t, w = Z a ++ true::t := by
  induction w with
  | nil => exact .inl rfl
  | cons b w ih =>
    cases b with
    | true => exact .inr ⟨0,w,rfl⟩
    | false =>
      rcases ih with h|⟨a,t,rfl⟩
      · exact .inl (congrArg (List.cons false) h)
      · exact .inr ⟨a+1,t,rfl⟩

end Gray
