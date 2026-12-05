import LeanVerify.Correctness
namespace LeanVerify
def ferenc_krausz_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (ferenc_krausz_aiDisburse ferenc_krausz_aiInitReserve 7 200).isSome = true := by decide
example : ferenc_krausz_aiDisburse ferenc_krausz_aiInitReserve 9 200 = none := by decide
example : ferenc_krausz_aiDisburse ferenc_krausz_aiInitReserve 7 600 = none := by decide
end LeanVerify
