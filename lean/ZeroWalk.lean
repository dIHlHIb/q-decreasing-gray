import LastAll
namespace Gray

def zeroCell : Region := fun d _ _ => d = 0

theorem zero_walk (n : Nat) : Walk n zeroCell (Z n) (Z n) := by
  apply (single _).change
  intro w
  constructor
  · rintro rfl
    exact ⟨0,0,Z n,.inl ⟨rfl,rfl,rfl⟩,rfl,rfl⟩
  · rintro ⟨d,j,v,h,hd,rfl⟩
    unfold zeroCell at hd
    rcases h with ⟨rfl,rfl,rfl⟩|⟨_,_,_,_⟩
    · rfl
    · omega

end Gray
