import ChainAppend
namespace Gray

theorem Chain.rev {xs : List Word} (h : Chain xs) : Chain xs.reverse := by
  induction xs with
  | nil => trivial
  | cons x xs ih =>
    cases xs with
    | nil => trivial
    | cons y ys =>
      rw [List.reverse_cons]
      exact (ih h.2).append (ys := [x]) (by trivial)
        (by rw [List.getLast?_reverse]; rfl) rfl h.1.symm

end Gray
