import LeanVerify.Invariants
namespace LeanVerify
theorem hero_of_alexandria_ai_curve_price_nonzero (supply : Nat) :
    hero_of_alexandria_aiCurvePrice supply > 0 := by
  unfold hero_of_alexandria_aiCurvePrice hero_of_alexandria_aiInitialPrice
  omega

theorem hero_of_alexandria_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hero_of_alexandria_aiDisburse st caller amt = none := by
  simp [hero_of_alexandria_aiDisburse, hAuth]

theorem hero_of_alexandria_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hero_of_alexandria_aiDisburse st caller amt = none := by
  unfold hero_of_alexandria_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
