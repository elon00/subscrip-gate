-- Grounded in subscrip-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def subscrip_gateUnitCostWei : Nat := 100000
def subscrip_gateMaxCap : Nat := 10000
def subscrip_gateDecimals : Nat := 18
inductive SubscripGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
