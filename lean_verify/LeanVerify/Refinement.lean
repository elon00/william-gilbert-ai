import LeanVerify.Correctness
namespace LeanVerify
def william_gilbert_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (william_gilbert_aiDisburse william_gilbert_aiInitReserve 7 200).isSome = true := by decide
example : william_gilbert_aiDisburse william_gilbert_aiInitReserve 9 200 = none := by decide
example : william_gilbert_aiDisburse william_gilbert_aiInitReserve 7 600 = none := by decide
end LeanVerify
