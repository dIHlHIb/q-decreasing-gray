import Empty
namespace Gray

theorem noConstant :
    ¬∃ xs, Listing 2 1 xs ∧ ∀ u ∈ xs, ∀ v ∈ xs, u = v := by
  rintro ⟨xs,⟨_,_,_,m⟩,h⟩
  have h0 := (m [false]).mpr ⟨rfl,zero_word 2 1⟩
  have h1 := (m [true]).mpr ⟨rfl,(dec_one _ _).mpr (zero_word 2 0)⟩
  have e := h _ h0 _ h1
  contradiction

end Gray
