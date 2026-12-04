import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_flashloan_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_flashloan_protocolMint st amt val = none := by
  simp [qmoosa_flashloan_protocolMint, hLock]

theorem qmoosa_flashloan_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_flashloan_protocolUnitCostWei) : qmoosa_flashloan_protocolMint st amt val = none := by
  unfold qmoosa_flashloan_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_flashloan_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_flashloan_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_flashloan_protocolAcceptOwner]
end LeanVerify
