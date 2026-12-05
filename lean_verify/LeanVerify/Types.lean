-- Grounded in bufferx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bufferx_lensUnitCostWei : Nat := 100000
def bufferx_lensMaxCap : Nat := 10000
def bufferx_lensDecimals : Nat := 18
inductive BufferxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
