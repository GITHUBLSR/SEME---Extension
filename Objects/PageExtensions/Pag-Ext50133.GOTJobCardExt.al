pageextension 50133 "GOT JobCardExt" extends "Job Card"
{
    // 1150-38 180404 SHTOMA New Field: "GOT Job Type"
    layout
    {
        addafter("Project Manager")
        {
            field("GOT Job Type"; Rec."GOT Job Type")
            {
                ApplicationArea = All;
            }
        }
    }
}

