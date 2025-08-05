#define PRINT(A) Print(#A + " = " + (string)A)
#include "define.mq5";
#include "trade/index.mq5";
#include "indicator/index.mq5";
#include "strategy/index.mq5";
#include "entity/position/index.mq5";
#include "orders/index.mq5";
#include "test/index.mq5";

PositionArray AllPositions;
int shiftCandle = 1;
int OnInit()
{
  return 0;
}
datetime preCandleTime = 0;
void OnTick()
{
  TrackAllPositions();
  if (preCandleTime == myTime(0))
  {
    return;
  }
  RunTestApp();
  RunStrategy(1);
  preCandleTime = myTime(0);
}