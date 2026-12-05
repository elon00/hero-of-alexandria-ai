import LeanVerify.Transitions
namespace LeanVerify
def hero_of_alexandria_aiCurvePrice (supply : Nat) : Nat :=
  hero_of_alexandria_aiInitialPrice + hero_of_alexandria_aiSlope * supply
end LeanVerify
