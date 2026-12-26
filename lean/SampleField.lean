import Profiles
namespace Gray

theorem sample_field {i} (H : samples i = true) : Field (i/200) (i%200) := by
  unfold samples row at H
  dsimp only at H
  obtain ⟨ht,ha⟩ := Bool.and_eq_true_iff.mp H
  have f := fun z => Bool.and_eq_true_iff.mp (List.all_eq_true.mp ha z (by cases z <;> simp))
  refine ⟨ht, ?_, fun z y hy => List.all_eq_true.mp (f z).2 y hy⟩
  intro z p hp hb
  obtain ⟨pos,legal⟩ := hp
  cases p with
  | zero => omega
  | succ j =>
    have e := List.all_eq_true.mp (f z).1 j (List.mem_range.mpr (by omega))
    cases z
    · simpa using e
    · simpa [legal rfl] using e

end Gray
