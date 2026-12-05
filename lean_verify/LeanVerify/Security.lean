import LeanVerify.Invariants
namespace LeanVerify
theorem chaumx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chaumx_lensMint st amt val = none := by
  simp [chaumx_lensMint, hLock]

theorem chaumx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chaumx_lensUnitCostWei) : chaumx_lensMint st amt val = none := by
  unfold chaumx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem chaumx_lens_zero_owner_rejected (st : ContractState) :
    chaumx_lensAcceptOwner st 0 = none := by
  simp [chaumx_lensAcceptOwner]
end LeanVerify
