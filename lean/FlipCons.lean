import Path
namespace Gray

theorem Flip.cons {x y} (h : Flip x y) (c : Bool) : Flip (c::x) (c::y) := by
  obtain ⟨u,v,b,rfl,rfl⟩ := h
  exact ⟨c::u,v,b,rfl,rfl⟩

end Gray
