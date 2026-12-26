import Map12
namespace Gray

theorem Grid12 : Grid 12 (basis 12) (fun top t => passes many 8 top t = true) :=
  transfer (L := 12) (by decide) (by decide) Map12

end Gray
