import LeanVerify.Correctness
namespace LeanVerify
def johannes_kepler_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (johannes_kepler_aiMint johannes_kepler_aiInit 2 (2 * johannes_kepler_aiUnitCostWei)).isSome = true := by decide
example : johannes_kepler_aiMint { johannes_kepler_aiInit with locked := 2 } 1 johannes_kepler_aiUnitCostWei = none := by decide
example : johannes_kepler_aiAcceptOwner johannes_kepler_aiInit 0 = none := by decide
end LeanVerify
