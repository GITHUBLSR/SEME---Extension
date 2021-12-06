pageextension 50115 "GOT DimensionValuesExt" extends "Dimension Values"
{
    // 1150-56 180614 SHTOMA New Field: 76710 - Comment copied from old DB
    layout
    {
        addafter("Consolidation Code")
        {
            field(Comment; "GOT Comment")
            {
                ApplicationArea = All;
            }
        }
    }
}

