#pragma implicitwith disable
Page 50015 "GOT Job Ledger Entry WS"
{
    // HELOHR New page to be used for WS.

    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Job Ledger Entry";
    SourceTableView = sorting("Entry No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Caption = 'Group';
                field(EntryNo; Rec."Entry No.")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        IF not Job_rec.Get(Rec."Job No.") THEN
            Clear(Job_rec);
    end;

    var
        Job_rec: Record Job;
}

#pragma implicitwith restore

