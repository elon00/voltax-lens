import LeanVerify.Invariants
namespace LeanVerify
theorem voltax_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voltax_lensMint st amt val = none := by
  simp [voltax_lensMint, hLock]

theorem voltax_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voltax_lensUnitCostWei) : voltax_lensMint st amt val = none := by
  unfold voltax_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem voltax_lens_zero_owner_rejected (st : ContractState) :
    voltax_lensAcceptOwner st 0 = none := by
  simp [voltax_lensAcceptOwner]
end LeanVerify
