import Cell
namespace Gray

theorem cell_inj {n d j v r i w} (a : Cell n d j v) (b : Cell n r i w)
    (e : stamp d j v = stamp r i w) : d = r ∧ j = i ∧ v = w := by
  rcases a with ⟨rfl,rfl,rfl⟩|⟨_,hj,hjd,hv⟩ <;>
    rcases b with ⟨rfl,rfl,rfl⟩|⟨_,hi,hir,hw⟩
  · exact ⟨rfl,rfl,rfl⟩
  · have m := contains_one (d := r) w hi
    rw [← e] at m
    simp [stamp,Z,O] at m
  · have m := contains_one (d := d) v hj
    rw [e] at m
    simp [stamp,Z,O] at m
  · obtain ⟨hu,he,h⟩ := unique_block hj hi hv.1 hw.1 e
    exact ⟨by omega,he,h⟩

end Gray
