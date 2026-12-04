import LeanVerify.Invariants
namespace LeanVerify
theorem bitcoin_and_beyond_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bitcoin_and_beyondMint st amt val = none := by
  simp [bitcoin_and_beyondMint, hLock]

theorem bitcoin_and_beyond_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bitcoin_and_beyondUnitCostWei) : bitcoin_and_beyondMint st amt val = none := by
  unfold bitcoin_and_beyondMint
  simp [Nat.not_le_of_lt hUnder]

theorem bitcoin_and_beyond_zero_owner_rejected (st : ContractState) :
    bitcoin_and_beyondAcceptOwner st 0 = none := by
  simp [bitcoin_and_beyondAcceptOwner]
end LeanVerify
