#pragma implicitwith disable
pageextension 50107 "GOT JobListExt" extends "Job List"
{
    // 1150-38 180404 SHTOMA New Field: "GOT Job Type"
    layout
    {
        addafter("% Invoiced")
        {
            field("GOT Job Type"; Rec."GOT Job Type")
            {
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

