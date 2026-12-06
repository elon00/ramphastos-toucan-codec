-- Grounded in ramphastos-toucan-codec (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ramphastos_toucan_codecUnitCostWei : Nat := 100000
def ramphastos_toucan_codecMaxCap : Nat := 10000
def ramphastos_toucan_codecDecimals : Nat := 18
inductive RamphastosToucanCodecErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
