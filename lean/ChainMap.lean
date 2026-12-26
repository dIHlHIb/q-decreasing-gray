import ChainReverse
namespace Gray

theorem Chain.map {xs : List Word} (h : Chain xs) (b : Bool) :
    Chain (xs.map (List.cons b)) := by
  induction xs with
  | nil => trivial
  | cons x xs ih =>
    cases xs with
    | nil => trivial
    | cons y ys => exact ⟨h.1.cons b, ih h.2⟩

end Gray
