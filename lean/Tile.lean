import Prepend
namespace Gray

def tile (d j : Nat) (H : Lang) : Region := fun r i w => r = d ∧ i = j ∧ H w

theorem tile_walk {n d j : Nat} (hd : d ≤ n) (hj : 1 ≤ j) (he : 2*j < d)
    {H x y} (a : Span (fun w => Starts (n-d) w ∧ H w) x y) :
    Walk n (tile d j H) (stamp d j x) (stamp d j y) := by
  apply (a.prepend (Z (d-j) ++ O j)).change
  intro t
  constructor
  · rintro ⟨w,⟨h,k⟩,rfl⟩
    exact ⟨d,j,w,.inr ⟨hd,hj,he,h⟩,⟨rfl,rfl,k⟩,rfl⟩
  · rintro ⟨r,i,w,h,⟨rfl,rfl,k⟩,rfl⟩
    rcases h with ⟨_,_,_⟩|⟨_,_,_,s⟩
    · omega
    exact ⟨w,⟨s,k⟩,rfl⟩

end Gray
