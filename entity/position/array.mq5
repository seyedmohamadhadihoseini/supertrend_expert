class PositionArray
{
private:
public:
    int length;
    Position arr[2000];
    void AddNewPosition(double price, double tp, double sl, datetime expireDate);
    void Remove(int index);
    int FindEmptyIndex();
    int GetRealLength();
    PositionArray(/* args */);
    ~PositionArray();
};

PositionArray::PositionArray(/* args */)
{
    length = 2000;
}
void PositionArray::AddNewPosition(double price, double tp, double sl, datetime expireDate)
{
    Position position = Position();
    position.Init(price, tp, sl, expireDate);
    position.isUsedByArray = true;
    position.state = "pending";
    int index = FindEmptyIndex();
    arr[index] = position;
}
int PositionArray::FindEmptyIndex()
{
    int index = -1;
    for (int i = 0; i < length; i++)
    {
        if (!(arr[i].isUsedByArray))
        {
            index = i;
            break;
        }
    }
    return index;
}
int PositionArray::GetRealLength()
{
    int count = 0;
    for (int i = 0; i < length; i++)
    {
        if (arr[i].isUsedByArray)
        {
            continue;
        }
        if (PositionSelectByTicket(arr[i].ticket))
        {
            count++;
        }
    }
    return count;
}
void PositionArray::Remove(int index)
{
    arr[index].isUsedByArray = false;
}
PositionArray::~PositionArray()
{
}
