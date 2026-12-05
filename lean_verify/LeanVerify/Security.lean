import LeanVerify.Invariants
namespace LeanVerify
theorem lexicon_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lexicon_lensMint st amt val = none := by
  simp [lexicon_lensMint, hLock]

theorem lexicon_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lexicon_lensUnitCostWei) : lexicon_lensMint st amt val = none := by
  unfold lexicon_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem lexicon_lens_zero_owner_rejected (st : ContractState) :
    lexicon_lensAcceptOwner st 0 = none := by
  simp [lexicon_lensAcceptOwner]
end LeanVerify
