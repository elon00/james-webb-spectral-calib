import LeanVerify.Invariants
namespace LeanVerify
theorem james_webb_spectral_calib_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : james_webb_spectral_calibMint st amt val = none := by
  simp [james_webb_spectral_calibMint, hLock]

theorem james_webb_spectral_calib_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * james_webb_spectral_calibUnitCostWei) : james_webb_spectral_calibMint st amt val = none := by
  unfold james_webb_spectral_calibMint
  simp [Nat.not_le_of_lt hUnder]

theorem james_webb_spectral_calib_zero_owner_rejected (st : ContractState) :
    james_webb_spectral_calibAcceptOwner st 0 = none := by
  simp [james_webb_spectral_calibAcceptOwner]
end LeanVerify
