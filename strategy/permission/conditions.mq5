bool IsLastCandlesHasDirection(int shift, bool isBuyTrend, int length)
{

    for (int i = shift; i < shift + length; i++)
    {
        if (isBuyTrend)
        {
            if (myClose(i) < myOpen(i))
            {
                return false;
            }
        }
        else
        {
            if (myClose(i) > myOpen(i))
            {
                return false;
            }
        }
    }
    return true;
}
bool IsMomemntomCandle(int shift)
{

    double high = myHigh(shift);
    double low = myLow(shift);
    double close = myClose(shift);
    double open = myOpen(shift);
    double bodyLength = MathAbs(open - close);
    double shaddowLength = (high - low) - bodyLength;

    return bodyLength > shaddowLength;
}
bool IsAtleastMomentomCandle(int shift, int length, int momentomCount)
{
    int count = 0;
    for (int i = shift; i < shift + length; i++)
    {
        if (IsMomemntomCandle(i))
        {
            count++;
        }
    }
    return count >= momentomCount;
}

int StartTrendShift()
{
    int shift = 0;
    for (int i = 0; i < 1000; i++)
    {
        if (IsBuyTrend(i) != IsBuyTrend(i + 1))
        {
            shift = i;
            break;
        }
    }
    return shift;
}
bool IsHasExtAfterTrendStart(int shift, int count, bool isForBuy)
{
    bool result = true;
    int maxShift = StartTrendShift();
    double countExt = isForBuy ? 0 : 999999999;
    for (int i = shift; i < shift + count; i++)
    {
        if (isForBuy && (myHigh(i) > countExt))
        {
            countExt = myHigh(i);
        }
        else if ((!isForBuy) && (myLow(i) < countExt))
        {
            countExt = myLow(i);
        }
    }

    for (int i = shift + count; i <= maxShift; i++)
    {
        if (isForBuy)
        {

            if (myHigh(i) > countExt)
            {
                result = false;
                break;
            }
        }
        else
        {
            if (myLow(i) < countExt)
            {
                result = false;
                break;
            }
        }
    }

    return result;
}

bool IsKCandleOfNCandleAgainstTrend(int shift, int k, int n, bool isForBuy)
{
    int count = 0;
    for (int i = shift; i < MathMin((shift + n),StartTrendShift()); i++)
    {
        if (isForBuy)
        {
            if (myClose(i) < myOpen(i))
            {
                count++;
            }
        }
        else
        {
            if (myClose(i) > myOpen(i))
            {
                count++;
            }
        }
    }
    return count >= k;
}