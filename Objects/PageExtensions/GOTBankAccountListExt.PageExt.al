
pageextension 50116 "GOT BankAccountListExt" extends "Bank Account List"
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
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Our Contact Code")
        {
            field(Balance; Rec.Balance)
            {
                ApplicationArea = Basic, Suite;
                ShowCaption = false;
            }
        }
        // addafter("Currency Code")
        // {
        //     field(BalanceLCY; Rec."Balance (LCY)")
        //     {
        //         ApplicationArea = Basic, Suite;
        //     }
        // }
        moveafter(BalanceAmt; BalanceLCY)
        addafter("Language Code")
        {
            field(BalanceLastStatement; Rec."Balance Last Statement")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            // field(BalanceatDate; Rec."Balance at Date")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Visible = false;
            // }
            // field(BalanceatDateLCY; Rec."Balance at Date (LCY)")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Visible = false;
            // }
        }
        moveafter(Name; "Bank Account No.")
    }
}



