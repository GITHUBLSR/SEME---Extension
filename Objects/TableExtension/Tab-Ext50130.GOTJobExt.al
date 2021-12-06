tableextension 50130 "GOT JobExt" extends Job
{
    // 1150-38 180404 SHTOMA New Field: 50003 - "GOT Job Type"
    fields
    {
        field(50003; "GOT Job Type"; Code[20])
        {
            Caption = 'GOT Job Type';
            TableRelation = "GOT Job Type";
        }
    }
}

