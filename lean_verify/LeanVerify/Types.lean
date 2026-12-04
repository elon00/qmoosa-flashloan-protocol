-- Grounded in qmoosa-flashloan-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, contracts/src/QmoosaFlashLender.sol, contracts/src/interfaces/IERC20.sol)
namespace LeanVerify
def qmoosa_flashloan_protocolUnitCostWei : Nat := 100000
def qmoosa_flashloan_protocolMaxCap : Nat := 10000
def qmoosa_flashloan_protocolDecimals : Nat := 18
inductive QmoosaFlashloanProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
