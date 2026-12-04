-- Grounded in nexusx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusxUnitCostWei : Nat := 1
def nexusxMaxCap : Nat := 10000
def nexusxDecimals : Nat := 9
inductive NexusxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
