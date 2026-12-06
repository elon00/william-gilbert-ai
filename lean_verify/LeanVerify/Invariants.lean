import LeanVerify.Transitions
namespace LeanVerify
def william_gilbert_aiCurvePrice (supply : Nat) : Nat :=
  william_gilbert_aiInitialPrice + william_gilbert_aiSlope * supply
end LeanVerify
