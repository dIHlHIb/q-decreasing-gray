import Cover
namespace Gray

def tag : Nat → Tree → Nat
  | _, .stop => 1
  | _, .cut m | 0, .fork m _ _ => m
  | h+1, .fork _ a b =>
      5 + (if h == 0 then 5 else if h == 1 then 30 else 905) * tag h a +
      match b with
      | none => 0
      | some t => tag h t

/-- Available subproblems. After removing a piece, mark every ancestor unavailable. -/
inductive Pool where
  | empty
  | tip (k : Nat)
  | node (k : Nat) (a b : Pool)

def pool : Nat → Tree → Pool
  | 0, t => .tip (tag 3 t)
  | _+1, .stop => .tip 1
  | _+1, .cut m => .tip m
  | h+1, t@(.fork _ a b) => .node (tag 3 t) (pool h a)
      (match b with | some c => pool h c | none => .empty)

def Pool.done : Pool → Bool
  | .empty => true
  | .tip _ => false
  | .node _ a b => a.done && b.done

def pick : Word → Pool → Nat × Pool
  | [], .tip k | [], .node k _ _ => (k, .empty)
  | false::w, .node _ a b =>
    let r := pick w a
    (r.1, .node 0 r.2 b)
  | true::w, .node _ a b =>
    let r := pick w b
    (r.1, .node 0 a r.2)
  | _, _ => (0, .empty)

abbrev Piece := Word × Nat × Nat
abbrev Claim := Nat × Nat × List (List Piece)
abbrev Table := Nat → List Claim

def attach : Word → Nat → Nat
  | [], x => x
  | b::w, x => b.toNat + 2*attach w x

def edge : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | n+1, a, b =>
    if a%2 == b%2 then edge n (a/2) (b/2) else a/2 == b/2

def route (T : Table) (v : Nat) : List Piece → Pool → Nat → Bool → Bool
  | [], g, e, first => !first && g.done && e == v
  | (w,x,y)::ps, g, e, first =>
    let r := pick w g
    (!w.isEmpty && r.1 != 0) &&
    ((T r.1).any fun c => (x == c.1 && y == c.2.1) || (y == c.1 && x == c.2.1)) &&
    (if first then e == attach w x else edge 8 e (attach w x)) &&
    route T v ps r.2 (attach w y) false

def passes (T : Table) (bound : Nat) (top : Bool) (t : Tree) : Bool :=
  let cs := T (tag 3 t)
  (!top || cs.any fun c => c.1 < bound && c.2.1 < bound) &&
  cs.all fun c => match t with
    | .stop => c.1 == 0 && c.2.1 == 0
    | _ => c.2.2.any fun ps => route T c.2.1 ps (pool 3 t) c.1 true

def row (T : Table) (bound K : Nat) (xs : List Nat) (s : Nat) : Bool :=
  let test := passes T bound
  test true (actual K s false (s+1)) &&
  [false,true].all fun z =>
    ((List.range 6).all fun i =>
      (z && (i+1)%(K-2) != 0) || test false (actual K s z (i+1))) &&
    (if s ≤ 6 then [0] else xs).all fun y => test false (tree K 6 s z 7 y)

end Gray
