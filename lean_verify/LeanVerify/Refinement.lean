import LeanVerify.Correctness
namespace LeanVerify
def assetvaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetvaultMint assetvaultInit 2 (2 * assetvaultUnitCostWei)).isSome = true := by decide
example : assetvaultMint { assetvaultInit with locked := 2 } 1 assetvaultUnitCostWei = none := by decide
example : assetvaultAcceptOwner assetvaultInit 0 = none := by decide
end LeanVerify
