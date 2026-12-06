import LeanVerify.Correctness
namespace LeanVerify
def documentverification999InitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (documentverification999Disburse documentverification999InitReserve 7 200).isSome = true := by decide
example : documentverification999Disburse documentverification999InitReserve 9 200 = none := by decide
example : documentverification999Disburse documentverification999InitReserve 7 600 = none := by decide
end LeanVerify
