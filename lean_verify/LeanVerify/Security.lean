import LeanVerify.Invariants
namespace LeanVerify
theorem ntrux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ntruxMint st amt val = none := by
  simp [ntruxMint, hLock]

theorem ntrux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ntruxUnitCostWei) : ntruxMint st amt val = none := by
  unfold ntruxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ntrux_zero_owner_rejected (st : ContractState) :
    ntruxAcceptOwner st 0 = none := by
  simp [ntruxAcceptOwner]
end LeanVerify
