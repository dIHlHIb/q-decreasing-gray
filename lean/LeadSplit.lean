import ZeroWord
namespace Gray

theorem lead_split (w : Word) : ∃ v, Boundary v ∧ w = O (lead true w) ++ v := by
  induction w with
  | nil => exact ⟨[],.inl rfl,rfl⟩
  | cons c w ih =>
    cases c with
    | false => exact ⟨false::w,.inr ⟨_,rfl⟩,rfl⟩
    | true =>
      obtain ⟨v,h,e⟩ := ih
      exact ⟨v,h,congrArg (List.cons true) e⟩

end Gray
