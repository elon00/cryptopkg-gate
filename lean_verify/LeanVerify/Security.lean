import LeanVerify.Invariants
namespace LeanVerify
theorem cryptopkg_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cryptopkg_gateMint st amt val = none := by
  simp [cryptopkg_gateMint, hLock]

theorem cryptopkg_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cryptopkg_gateUnitCostWei) : cryptopkg_gateMint st amt val = none := by
  unfold cryptopkg_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem cryptopkg_gate_zero_owner_rejected (st : ContractState) :
    cryptopkg_gateAcceptOwner st 0 = none := by
  simp [cryptopkg_gateAcceptOwner]
end LeanVerify
