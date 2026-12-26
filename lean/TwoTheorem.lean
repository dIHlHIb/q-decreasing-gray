import Certified
import Grid04
import Clocks04
namespace Gray

theorem twoTheorem (n : Nat) :
    ∃ ws, Listing 2 n ws ∧ ∀ x, ws.head? = some x ∨ ws.getLast? = some x → Short 4 x :=
  certified (q := 2) (k := 4) (T := two) (by decide) Clocks04 Grid04 n

end Gray
