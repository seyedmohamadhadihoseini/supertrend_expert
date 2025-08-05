#include "permission/index.mq5";
#include  "conditions/index.mq5";
#include "timing/index.mq5";
#include "trade/index.mq5";

void RunStrategy(int shift)
{
    if(!IsInTradeTime()){
        return;
    }
    bool isBuyTrend = IsBuyTrend(shift);
    bool permission = GetPermission(shift, isBuyTrend);

    
    if (permission && IsHasDirection(shift,!isBuyTrend))
    {
        // do trade 
    }
    
}