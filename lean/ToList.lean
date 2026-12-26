import Free
namespace Gray

theorem toList {q n x y} (h : Span (Language q n) x y) :
    ∃ xs, Listing q n xs ∧ xs.head? = some x ∧ xs.getLast? = some y := by
  obtain ⟨xs,f,l,nd,c,m⟩ := h
  exact ⟨xs,⟨by intro e; simp [e] at f,nd,c,m⟩,f,l⟩

end Gray
