import Std
namespace Gray

abbrev Word := List Bool

/-- The zero run starts at a boundary and is followed by the full one run.
Initial ones are free. The last one run may reach the end of the word. -/
def Decreasing (q : Nat) (w : Word) : Prop :=
  ∀ (u v : Word) (a b : Nat), 0 < a →
    (u = [] ∨ ∃ t, u = t ++ [true]) →
    (v = [] ∨ ∃ t, v = false :: t) →
    w = u ++ List.replicate a false ++ List.replicate b true ++ v →
    0 < b → b < q * a

def Flip (x y : Word) : Prop :=
  ∃ (u v : Word) (b : Bool), x = u ++ b :: v ∧ y = u ++ (!b) :: v

def Chain : List Word → Prop
  | [] | [_] => True
  | x :: y :: xs => Flip x y ∧ Chain (y :: xs)

def Listing (q n : Nat) (xs : List Word) : Prop :=
  xs ≠ [] ∧ xs.Nodup ∧ Chain xs ∧
  ∀ w, w ∈ xs ↔ w.length = n ∧ Decreasing q w

def Short (k : Nat) (w : Word) : Prop := ∀ b ∈ w.drop k, b = false

def Theorem1 : Prop :=
  ∀ q n : Nat, 1 ≤ q → ∃ xs : List Word, Listing q n xs ∧
    (2 ≤ q → ∀ x, xs.head? = some x ∨ xs.getLast? = some x →
      Short (if q = 2 then 4 else 3) x)

end Gray
