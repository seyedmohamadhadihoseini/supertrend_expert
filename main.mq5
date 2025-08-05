#define PRINT(A) Print(#A + " = " + (string)A)
#include "define.mq5";
#include "indicator/index.mq5";
#include "strategy/index.mq5";
#include "test/index.mq5";


int shiftCandle = 1;
int OnInit()
{
  return 0;
}
datetime preCandleTime = 0;
void OnTick()
{
  if (preCandleTime == myTime(0))
  {
    return;
  }
  RunTestApp();
  RunStrategy(1);
  preCandleTime = myTime(0);
}