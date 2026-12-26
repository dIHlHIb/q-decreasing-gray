import Done
namespace Gray

theorem Ready.take {T top g P x y} (r : Ready T top g P) (w : Word)
    (pos : w = [] → top = false)
    (nz : (pick w g).1 ≠ 0) (e : Request T (pick w g).1 x y) :
    ∃ A B, Split P A B ∧ Codes A (attach w x) (attach w y) ∧
      Ready T false (pick w g).2 B := by
  induction w generalizing top g P with
  | nil =>
    cases r with
    | empty => exact False.elim (nz rfl)
    | tip ok | node ok _ _ =>
      exact ⟨_,_, ⟨fun _ => ⟨Or.inl,fun h => h.elim id False.elim⟩, fun _ _ h => h⟩,
        (ok (pos rfl) nz).get e, .empty false⟩
  | cons b w ih =>
    cases r with
    | empty | tip => cases b <;> exact False.elim (nz rfl)
    | node _ l h =>
      cases b
      · obtain ⟨A,B,s,a,c⟩ := ih l (fun _ => rfl) nz e
        exact ⟨_,_,s.left _,a.cons false, .node (by simp) c h⟩
      · obtain ⟨A,B,s,a,c⟩ := ih h (fun _ => rfl) nz e
        exact ⟨_,_,s.right _,a.cons true, .node (by simp) l c⟩

end Gray
