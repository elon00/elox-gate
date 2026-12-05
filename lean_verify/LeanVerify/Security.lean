import LeanVerify.Invariants
namespace LeanVerify
theorem elox_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elox_gateMint st amt val = none := by
  simp [elox_gateMint, hLock]

theorem elox_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elox_gateUnitCostWei) : elox_gateMint st amt val = none := by
  unfold elox_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem elox_gate_zero_owner_rejected (st : ContractState) :
    elox_gateAcceptOwner st 0 = none := by
  simp [elox_gateAcceptOwner]
end LeanVerify
