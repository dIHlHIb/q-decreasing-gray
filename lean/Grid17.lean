import Map17
namespace Gray

theorem Grid17 : Grid 17 (basis 17) (fun top t => passes many 8 top t = true) :=
  transfer (L := 17) (by decide) (by decide) Map17

end Gray
