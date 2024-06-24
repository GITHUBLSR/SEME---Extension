#pragma implicitwith disable
page 50005 "GOT Finance Activities"
{
    // DR-1001 190508 New Page

    Caption = 'Activities';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Finance Cue";

    layout
    {
        area(content)
        {
            cuegroup(Approvals)
            {
                Caption = 'Approvals';
                //10241 Need to Fix<<
                // field(RequestsSentforApproval; Rec."Requests Sent for Approval")
                // {
                //     ApplicationArea = Suite;
                //     DrillDownPageID = "Approval Entries";
                //     ToolTip = 'Specifies request for certain documents, cards, or journal lines that your approver must approve before you can proceed.';
                // }
                // field(RequeststoApprove; Rec."Requests to Approve")
                // {
                //     ApplicationArea = Suite;
                //     DrillDownPageID = "Requests to Approve";
                //     ToolTip = 'Specifies request for certain documents, cards, or journal lines that you must approve for other users before they can proceed.';
                // }
                //10241 Need to Fix
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        Rec.SetFilter("Due Date Filter", '<=%1', WorkDate());
        Rec.SetFilter("Overdue Date Filter", '<%1', WorkDate());
        // Rec.SetFilter("User ID Filter", UserId); //10241 Need to Fix >>
    end;
}

#pragma implicitwith restore

