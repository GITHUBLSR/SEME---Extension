pageextension 50138 "GOT Job Ledger Entries" extends "Job Ledger Entries"
{
    layout
    {
        addafter("DateTime Adjusted")
        {
            field("Resource Group No."; Rec."Resource Group No.")
            {
                ApplicationArea = All;
            }
        }

    }
}