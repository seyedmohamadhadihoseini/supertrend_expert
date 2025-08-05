void TrackAllPositions()
{
    for (int i = 0; i < AllPositions.length; i++)
    {
        Position pos = AllPositions.arr[i];
        if (pos.isUsedByArray)
        {
            continue;
        }
        if (pos.state == "pending")
        {
            // check for enter position
        }
        else if (pos.state == "running")
        {
            // handle opened position
        }
    }
}