import Replay
namespace Gray

theorem rows {T : Table} {b K : Nat} {xs : List Nat}
    (H : ∀ s, s ≤ 9*K+6 → row T b K xs s = true) :
    Grid K xs (fun top t => passes T b top t = true) := by
  intro s hs
  have h := H s hs
  unfold row at h
  dsimp only at h
  obtain ⟨ht,ha⟩ := Bool.and_eq_true_iff.mp h
  have f := fun z => Bool.and_eq_true_iff.mp (List.all_eq_true.mp ha z (by cases z <;> simp))
  refine ⟨ht, ?_, fun z y hy => List.all_eq_true.mp (f z).2 y hy⟩
  intro z p hp hb
  obtain ⟨pos,legal⟩ := hp
  cases p with
  | zero => omega
  | succ i =>
    have e := List.all_eq_true.mp (f z).1 i (List.mem_range.mpr (by omega))
    cases z
    · simpa using e
    · simpa [legal rfl] using e

end Gray
