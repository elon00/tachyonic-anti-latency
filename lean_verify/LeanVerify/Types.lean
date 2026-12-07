-- Grounded in tachyonic-anti-latency (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tachyonic_anti_latencyUnitCostWei : Nat := 100000
def tachyonic_anti_latencyMaxCap : Nat := 10000
def tachyonic_anti_latencyDecimals : Nat := 18
inductive TachyonicAntiLatencyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
