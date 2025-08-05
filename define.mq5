double myHigh(int shift)
{
    return iHigh(_Symbol, PERIOD_CURRENT, shift);
}
double myOpen(int shift)
{
    return iOpen(_Symbol, PERIOD_CURRENT, shift);
}
double myLow(int shift)
{
    return iLow(_Symbol, PERIOD_CURRENT, shift);
}
double myClose(int shift)
{
    return iClose(_Symbol, PERIOD_CURRENT, shift);
}
datetime myTime(int shift)
{
    return iTime(_Symbol, PERIOD_CURRENT, shift);
}
bool IsHasDirection(int shift,bool isBullish)
{
    double open = myOpen(shift);
    double close = myClose(shift);
    bool result = false;
    if(isBullish){
        if(close >= open){
            result =  true;
        }
    }
    else{
        if(open >= close){
            result = true;
        }
    }
    return result;
}
double myAsk(){
    return SymbolInfoDouble(_Symbol, SYMBOL_ASK);
}
double myBid(){
    
    return SymbolInfoDouble(_Symbol, SYMBOL_BID);
}