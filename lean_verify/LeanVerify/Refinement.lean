import LeanVerify.Correctness
namespace LeanVerify
def truxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (truxMint truxInit 2 (2 * truxUnitCostWei)).isSome = true := by decide
example : truxMint { truxInit with locked := 2 } 1 truxUnitCostWei = none := by decide
example : truxAcceptOwner truxInit 0 = none := by decide
end LeanVerify
