input int rivard_per_risk = 2;
input double risk_percent = 2;
input int expire_position_candle = 5;
input double min_sl_pip = 2;
input int maxSyncTradeAllowed = 5;
#include "helper.mq5";
void DoTradeWithLimit(int shift, bool isForBuy)
{
    datetime expireDate = myTime(-1 * expire_position_candle);
    double price = FindExestExt(shift, 3, isForBuy);
    double sl = FindExestExt(shift, 3, !isForBuy);
    double risk = MathAbs(price - sl);
    double rivard = risk * rivard_per_risk;
    double tp = isForBuy ? (price + rivard) : (price - rivard);
    int position_count = AllPositions.GetRealLength();
    if (position_count < maxSyncTradeAllowed && risk >= (min_sl_pip * 10 * _Point))
    {
        AllPositions.AddNewPosition(price, tp, sl, expireDate);
    }
    else
    {
        Print("condition for trade but we reach to max position allowed by user");
    }
}
