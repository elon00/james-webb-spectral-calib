import LeanVerify.Correctness
namespace LeanVerify
def james_webb_spectral_calibInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (james_webb_spectral_calibMint james_webb_spectral_calibInit 2 (2 * james_webb_spectral_calibUnitCostWei)).isSome = true := by decide
example : james_webb_spectral_calibMint { james_webb_spectral_calibInit with locked := 2 } 1 james_webb_spectral_calibUnitCostWei = none := by decide
example : james_webb_spectral_calibAcceptOwner james_webb_spectral_calibInit 0 = none := by decide
end LeanVerify
