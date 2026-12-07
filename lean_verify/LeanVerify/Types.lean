-- Grounded in james-webb-spectral-calib (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def james_webb_spectral_calibUnitCostWei : Nat := 100000
def james_webb_spectral_calibMaxCap : Nat := 10000
def james_webb_spectral_calibDecimals : Nat := 18
inductive JamesWebbSpectralCalibErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
