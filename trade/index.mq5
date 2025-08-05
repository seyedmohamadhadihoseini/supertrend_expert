#include <Trade\Trade.mqh>
CTrade trade;
ulong OpenPosition(ENUM_ORDER_TYPE  type,double riskPercent,double sl,double tp){
    
    double price = type == ORDER_TYPE_BUY ? myAsk():myBid();
    double vol = GetVolumePerRisk(price,sl,riskPercent);
    trade.PositionOpen(_Symbol,type,vol,price,sl,tp,"opened by developerseyed@gmail.com");
    return trade.ResultRetcode();
}
double GetVolumePerRisk(double price,double sl,double riskPercent){
    double balance = AccountInfoDouble(ACCOUNT_BALANCE);
    
    double risk_money = balance * riskPercent / 100;

    double point_value = GetPointValue(1);

    return 0.01;
}   
double GetPointValue(double forLot){


    return 0.01;
}