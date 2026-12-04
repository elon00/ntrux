import LeanVerify.Correctness
namespace LeanVerify
def ntruxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ntruxMint ntruxInit 2 (2 * ntruxUnitCostWei)).isSome = true := by decide
example : ntruxMint { ntruxInit with locked := 2 } 1 ntruxUnitCostWei = none := by decide
example : ntruxAcceptOwner ntruxInit 0 = none := by decide
end LeanVerify
