-- Grounded in juice-jupiter-icy-explorer (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def juice_jupiter_icy_explorerUnitCostWei : Nat := 100000
def juice_jupiter_icy_explorerMaxCap : Nat := 10000
def juice_jupiter_icy_explorerDecimals : Nat := 18
inductive JuiceJupiterIcyExplorerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
