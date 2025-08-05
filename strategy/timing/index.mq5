input int start_hour = 1;
input int start_min = 30;
input int end_hour = 21;
input int end_min = 30;
input string week_days = "12345";

bool IsInTradeTime()
{
    return IsInTradeDay() && IsInTimeRange(start_hour, start_min, end_hour, end_min);
}
bool IsInTradeDay()
{
    MqlDateTime ct;
    TimeCurrent(ct);

    int dayOfWeek = ct.day_of_week;
    return StringFind(week_days, (string(ct.day_of_week)), 0) >= 0;
}
bool IsInTimeRange(int first_hour, int first_min, int second_hour, int second_min)
{
    MqlDateTime ct;
    TimeCurrent(ct);

    bool result = (ct.hour > first_hour && ct.hour < second_hour);
    if (ct.hour == first_hour && ct.min >= first_min)
    {
        result = true;
    }
    if (ct.hour == second_hour && ct.min <= second_min)
    {
        result = true;
    }

    return result;
}