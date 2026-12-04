import LeanVerify.Correctness
namespace LeanVerify
def bitcoin_and_beyondInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bitcoin_and_beyondMint bitcoin_and_beyondInit 2 (2 * bitcoin_and_beyondUnitCostWei)).isSome = true := by decide
example : bitcoin_and_beyondMint { bitcoin_and_beyondInit with locked := 2 } 1 bitcoin_and_beyondUnitCostWei = none := by decide
example : bitcoin_and_beyondAcceptOwner bitcoin_and_beyondInit 0 = none := by decide
end LeanVerify
