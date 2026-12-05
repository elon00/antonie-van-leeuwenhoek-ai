import LeanVerify.Correctness
namespace LeanVerify
def antonie_van_leeuwenhoek_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (antonie_van_leeuwenhoek_aiDisburse antonie_van_leeuwenhoek_aiInitReserve 7 200).isSome = true := by decide
example : antonie_van_leeuwenhoek_aiDisburse antonie_van_leeuwenhoek_aiInitReserve 9 200 = none := by decide
example : antonie_van_leeuwenhoek_aiDisburse antonie_van_leeuwenhoek_aiInitReserve 7 600 = none := by decide
end LeanVerify
