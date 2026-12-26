import Allowed
namespace Gray

theorem endRun : ¬Decreasing 2 [false,true,true] := by
  intro h
  have bad := h [] [] 1 2 (by decide) (.inl rfl) (.inl rfl) rfl (by decide)
  contradiction

end Gray
