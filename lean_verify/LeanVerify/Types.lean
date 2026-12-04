-- Grounded in Bitcoin-and-Beyond (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def bitcoin_and_beyondUnitCostWei : Nat := 100000
def bitcoin_and_beyondMaxCap : Nat := 10000
def bitcoin_and_beyondDecimals : Nat := 18
inductive BitcoinAndBeyondErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
