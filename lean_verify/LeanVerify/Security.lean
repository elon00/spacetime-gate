import LeanVerify.Invariants
namespace LeanVerify
theorem spacetime_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spacetime_gateMint st amt val = none := by
  simp [spacetime_gateMint, hLock]

theorem spacetime_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spacetime_gateUnitCostWei) : spacetime_gateMint st amt val = none := by
  unfold spacetime_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem spacetime_gate_zero_owner_rejected (st : ContractState) :
    spacetime_gateAcceptOwner st 0 = none := by
  simp [spacetime_gateAcceptOwner]
end LeanVerify
