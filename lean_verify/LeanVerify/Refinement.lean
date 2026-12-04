import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_flashloan_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_flashloan_protocolMint qmoosa_flashloan_protocolInit 2 (2 * qmoosa_flashloan_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_flashloan_protocolMint { qmoosa_flashloan_protocolInit with locked := 2 } 1 qmoosa_flashloan_protocolUnitCostWei = none := by decide
example : qmoosa_flashloan_protocolAcceptOwner qmoosa_flashloan_protocolInit 0 = none := by decide
end LeanVerify
