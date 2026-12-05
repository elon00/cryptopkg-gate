-- Grounded in cryptopkg-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cryptopkg_gateUnitCostWei : Nat := 100000
def cryptopkg_gateMaxCap : Nat := 10000
def cryptopkg_gateDecimals : Nat := 18
inductive CryptopkgGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
