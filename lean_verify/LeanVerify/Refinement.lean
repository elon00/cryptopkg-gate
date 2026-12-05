import LeanVerify.Correctness
namespace LeanVerify
def cryptopkg_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cryptopkg_gateMint cryptopkg_gateInit 2 (2 * cryptopkg_gateUnitCostWei)).isSome = true := by decide
example : cryptopkg_gateMint { cryptopkg_gateInit with locked := 2 } 1 cryptopkg_gateUnitCostWei = none := by decide
example : cryptopkg_gateAcceptOwner cryptopkg_gateInit 0 = none := by decide
end LeanVerify
