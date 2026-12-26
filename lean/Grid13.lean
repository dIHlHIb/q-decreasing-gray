import Map13
namespace Gray

theorem Grid13 : Grid 13 (basis 13) (fun top t => passes many 8 top t = true) :=
  transfer (L := 13) (by decide) (by decide) Map13

end Gray
