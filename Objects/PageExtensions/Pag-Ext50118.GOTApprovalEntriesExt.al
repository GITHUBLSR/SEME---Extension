#pragma implicitwith disable
PageExtension 50118 "GOT ApprovalEntriesExt" extends "Approval Entries"
{
    layout
    {
        addafter(Change)
        {
            part(ChangeHistory; "GOT WF Record Change FactBox")
            {
                ApplicationArea = All;
                Caption = 'Change History';
                Editable = false;
                ShowFilter = false;
                SubPageLink = "Table No." = field("Table ID"),
                              "Workflow Step Instance ID" = field("Workflow Step Instance ID");
                UpdatePropagation = SubPart;
                Visible = ShowChangeHistory;
            }
        }
    }
    actions
    {


    }

    var
        [InDataSet]
        ShowChangeHistory: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        //>>DR-1001
        ShowChangeHistory := Rec.Status = Rec.Status::Approved;
        //<<DR-1001     
    end;
}

#pragma implicitwith restore

