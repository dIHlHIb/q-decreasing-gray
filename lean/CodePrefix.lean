import Ends
namespace Gray

theorem Codes.cons {P u v} (h : Codes P u v) (b : Bool) :
    Codes (pre b P) (b.toNat+2*u) (b.toNat+2*v) := by
  obtain ⟨x,y,h,rfl,rfl⟩ := h
  exact ⟨_,_,h.cons b,rfl,rfl⟩

end Gray
