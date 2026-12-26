import Map14
namespace Gray

theorem Grid14 : Grid 14 (basis 14) (fun top t => passes many 8 top t = true) :=
  transfer (L := 14) (by decide) (by decide) Map14

end Gray
