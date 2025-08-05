class Position
{
private:
    
public:
    ulong ticket;
    double tp;
    double sl;
    ENUM_ORDER_TYPE  type;
    double entry_price;
    datetime expireDate;
    bool isUsedByArray ;
    string state;

    Position(/* args */);
    Position(const Position&other);
    void Init(double price,double _tp,double _sl,datetime expireDate);
    ~Position();
};

Position::Position(/* args */)
{
    state = "free";
    isUsedByArray = false;
}
Position::Position(const Position&other){
    ticket = other.ticket;
    tp = other.tp;
    sl = other.sl;
    entry_price = other.entry_price;
    expireDate = other.expireDate;
    isUsedByArray = other.isUsedByArray;
    state = other.state;
}
void Position::Init(double price,double _tp,double _sl,datetime _expireDate){
    entry_price = price;
    tp = _tp;
    sl = _sl;
    expireDate = _expireDate;
}
Position::~Position()
{
}
