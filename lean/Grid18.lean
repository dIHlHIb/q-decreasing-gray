import Map18
namespace Gray

theorem Grid18 : Grid 18 (basis 18) (fun top t => passes many 8 top t = true) :=
  transfer (L := 18) (by decide) (by decide) Map18

end Gray
