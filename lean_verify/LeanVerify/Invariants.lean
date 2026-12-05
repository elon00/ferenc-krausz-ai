import LeanVerify.Transitions
namespace LeanVerify
def ferenc_krausz_aiCurvePrice (supply : Nat) : Nat :=
  ferenc_krausz_aiInitialPrice + ferenc_krausz_aiSlope * supply
end LeanVerify
