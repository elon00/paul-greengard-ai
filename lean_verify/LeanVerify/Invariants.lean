import LeanVerify.Transitions
namespace LeanVerify
def paul_greengard_aiCurvePrice (supply : Nat) : Nat :=
  paul_greengard_aiInitialPrice + paul_greengard_aiSlope * supply
end LeanVerify
