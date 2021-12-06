#pragma implicitwith disable
PageExtension 50116 "GOT BankAccountListExt" extends "Bank Account List"
{
    layout
    {
        modify("Phone No.")
        {
            Editable = false;
        }

        modify("Search Name")
        {
            Visible = false;
        }

        addafter(Name)
        {
            field(BankBranchNo; Rec."Bank Branch No.")
            {
                ApplicationArea = Basic;
            }
        }
        addafter("Our Contact Code")
        {
            field(Balance; Rec.Balance)
            {
                ApplicationArea = Basic;
                ShowCaption = false;
            }
        }
        addafter("Currency Code")
        {
            field(BalanceLCY; Rec."Balance (LCY)")
            {
                ApplicationArea = Basic;
            }
        }
        addafter("Language Code")
        {
            field(BalanceLastStatement; Rec."Balance Last Statement")
            {
                ApplicationArea = Basic;
                Visible = false;
            }
            field(BalanceatDate; Rec."Balance at Date")
            {
                ApplicationArea = Basic;
                Visible = false;
            }
            field(BalanceatDateLCY; Rec."Balance at Date (LCY)")
            {
                ApplicationArea = Basic;
                Visible = false;
            }
        }
        moveafter(Name; "Bank Account No.")
    }
}

#pragma implicitwith restore

