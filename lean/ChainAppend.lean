import FlipCons
namespace Gray

theorem Chain.append {xs ys : List Word} {x y : Word} (a : Chain xs) (b : Chain ys)
    (lx : xs.getLast? = some x) (fy : ys.head? = some y) (e : Flip x y) :
    Chain (xs ++ ys) := by
  induction xs with
  | nil => simp at lx
  | cons u us ih =>
    cases us with
    | nil =>
      cases ys with
      | nil => simp at fy
      | cons v vs =>
        simp at lx fy
        subst u v
        exact ⟨e,b⟩
    | cons v vs =>
      exact ⟨a.1, ih a.2 lx⟩

end Gray
