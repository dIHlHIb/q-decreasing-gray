import Map16
namespace Gray

theorem Grid16 : Grid 16 (basis 16) (fun top t => passes many 8 top t = true) :=
  transfer (L := 16) (by decide) (by decide) Map16

end Gray
