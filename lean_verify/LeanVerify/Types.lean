-- Grounded in ciphx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ciphxUnitCostWei : Nat := 1
def ciphxMaxCap : Nat := 10000
def ciphxDecimals : Nat := 9
inductive CiphxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
