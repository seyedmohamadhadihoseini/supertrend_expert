double FindExestExt(int shift, int lenght, bool isForBuy)
{
    double result = isForBuy ? 0 : 99999999;
    for (int i = shift; i < shift + lenght; i++)
    {
        double high = myHigh(i);
        double low = myLow(i);

        result = isForBuy ? (high > result ? high : result) : (low < result ? low : result);
    }
    return result;
}