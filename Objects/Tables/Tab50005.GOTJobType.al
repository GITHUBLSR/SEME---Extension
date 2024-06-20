table 50005 "GOT Job Type"
{
    // 1150-38 180404 SHTOMA New Table

    Caption = 'Job Type';
    DataCaptionFields = "Code", Description;
    DrillDownPageId = "GOT Finance Activities";
    LookupPageId = "GOT Finance Activities";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }
}

