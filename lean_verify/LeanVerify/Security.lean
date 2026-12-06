import LeanVerify.Invariants
namespace LeanVerify
theorem ramphastos_toucan_codec_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ramphastos_toucan_codecMint st amt val = none := by
  simp [ramphastos_toucan_codecMint, hLock]

theorem ramphastos_toucan_codec_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ramphastos_toucan_codecUnitCostWei) : ramphastos_toucan_codecMint st amt val = none := by
  unfold ramphastos_toucan_codecMint
  simp [Nat.not_le_of_lt hUnder]

theorem ramphastos_toucan_codec_zero_owner_rejected (st : ContractState) :
    ramphastos_toucan_codecAcceptOwner st 0 = none := by
  simp [ramphastos_toucan_codecAcceptOwner]
end LeanVerify
