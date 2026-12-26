import BeginTail
namespace Gray

theorem stamp_flip (d j : Nat) {w v} (h : Flip w v) :
    Flip (stamp d j w) (stamp d j v) := by
  obtain ⟨u,t,b,rfl,rfl⟩ := h
  exact ⟨Z (d-j) ++ O j ++ u,t,b,by simp [stamp],by simp [stamp]⟩

end Gray
