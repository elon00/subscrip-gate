import LeanVerify.Invariants
namespace LeanVerify
theorem subscrip_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : subscrip_gateMint st amt val = none := by
  simp [subscrip_gateMint, hLock]

theorem subscrip_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * subscrip_gateUnitCostWei) : subscrip_gateMint st amt val = none := by
  unfold subscrip_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem subscrip_gate_zero_owner_rejected (st : ContractState) :
    subscrip_gateAcceptOwner st 0 = none := by
  simp [subscrip_gateAcceptOwner]
end LeanVerify
