import Replay
namespace Gray

abbrev Lang := Word → Prop

def Span (P : Lang) (x y : Word) : Prop :=
  ∃ ws : List Word, ws.head? = some x ∧ ws.getLast? = some y ∧ ws.Nodup ∧
    Chain ws ∧ ∀ w, w ∈ ws ↔ P w

def Split (P A B : Lang) : Prop :=
  (∀ w, P w ↔ A w ∨ B w) ∧ ∀ w, A w → B w → False

def pre (b : Bool) (P : Lang) : Lang := fun w => ∃ v, w = b::v ∧ P v

def code (w : Word) := attach w 0

def Codes (P : Lang) (u v : Nat) : Prop :=
  ∃ x y, Span P x y ∧ code x = u ∧ code y = v

theorem Flip.symm {x y} (h : Flip x y) : Flip y x := by
  obtain ⟨u,v,b,rfl,rfl⟩ := h
  exact ⟨u,v,!b,rfl,by simp⟩

end Gray
