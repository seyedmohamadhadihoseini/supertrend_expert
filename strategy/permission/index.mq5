#include "conditions.mq5";
input int n_count = 5;
input int k_count = 2;
bool GetPermission(int shift, bool isBuyTrend)
{

    static bool permission = false;
    if (permission)
    {
        if (IsKCandleOfNCandleAgainstTrend(shift, k_count, n_count, isBuyTrend))
        {
            permission = false;
        }
    }
    else
    {
        if (IsLastCandlesHasDirection(shift, isBuyTrend, 3))
        {
            if (IsAtleastMomentomCandle(shift, 3, 2))
            {

                if (IsHasExtAfterTrendStart(shift, 2, isBuyTrend))
                {
                    permission = true;
                }
            }
        }
    }

    return permission;
}