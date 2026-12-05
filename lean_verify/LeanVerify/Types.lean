-- Grounded in airx (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def airxUnitCostWei : Nat := 1
def airxMaxCap : Nat := 10000
def airxDecimals : Nat := 9
inductive AirxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
