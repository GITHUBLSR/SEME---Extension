table 50009 "GOT Analysis View Bud Buffer"
{
    Caption = 'Analysis View Budget Buffer';

    fields
    {
        field(1; "Project Code"; Code[20])
        {
            Caption = 'Project Code';
        }
        field(2; Amount; Decimal)
        {
            Caption = 'Amount';
        }
    }

    keys
    {
        key(Key1; "Project Code")
        {
        }
    }

    fieldgroups
    {
    }
}

