import Map15
namespace Gray

theorem Grid15 : Grid 15 (basis 15) (fun top t => passes many 8 top t = true) :=
  transfer (L := 15) (by decide) (by decide) Map15

end Gray
