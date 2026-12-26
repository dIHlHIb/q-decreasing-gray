import StartWalk
namespace Gray

theorem unit_walk (n : Nat) : Span (Language 1 n) (O n) (E n) := by
  induction n with
  | zero =>
    apply (single []).change
    intro w
    have d : Decreasing 1 [] := zero_word 1 0
    simp [Language]
    exact fun e => e.symm ▸ d
  | succ n ih =>
    apply (ih.cons true).join (start_walk (n+1))
    · constructor
      · rintro (_|⟨_|_,w⟩) <;> simp [Language,Starts,pre,Boundary]
      · rintro _ ⟨v,rfl,_⟩ ⟨h,_⟩
        simp [Boundary] at h
    · exact ⟨[],E n,true,rfl,rfl⟩

end Gray
