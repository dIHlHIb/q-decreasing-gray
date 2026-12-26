import Join
namespace Gray

@[simp] theorem code_cons (b : Bool) (w : Word) : code (b::w) = b.toNat + 2*code w := rfl

end Gray
