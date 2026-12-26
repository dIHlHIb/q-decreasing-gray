import Reframe
namespace Gray

theorem Walk.rev {n F x y} (h : Walk n F x y) : Walk n F y x := Span.rev h

end Gray
