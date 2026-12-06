-- Grounded in johannes-kepler-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def johannes_kepler_aiUnitCostWei : Nat := 1
def johannes_kepler_aiMaxCap : Nat := 10000
def johannes_kepler_aiDecimals : Nat := 9
inductive JohannesKeplerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
