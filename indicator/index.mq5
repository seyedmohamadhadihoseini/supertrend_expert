bool IsBuyTrend(int shift)
{
    int length = 1;
    int handler = iCustom(_Symbol, PERIOD_CURRENT, "MQLTA MT5 Supertrend Line");
    double buffer[];
    int copy = CopyBuffer(handler, 1, shift, length, buffer);
    return buffer[0] == 0;
}