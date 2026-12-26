import Map11
namespace Gray

theorem Grid11 : Grid 11 (basis 11) (fun top t => passes many 8 top t = true) :=
  transfer (L := 11) (by decide) (by decide) Map11

end Gray
