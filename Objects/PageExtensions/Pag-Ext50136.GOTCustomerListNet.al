#pragma implicitwith disable
pageextension 50136 "GOT CustomerListNet" extends "Customer List"
{
    layout
    {
        modify("Post Code")
        {
            Visible = true;
        }
        modify("Payment Terms Code")
        {
            Visible = true;
        }
        modify("Reminder Terms Code")
        {
            Visible = true;
        }
        modify("Fin. Charge Terms Code")
        {
            Visible = true;
        }
        modify("Language Code")
        {
            Visible = true;
        }
        modify("Currency Code")
        {
            Visible = true;
        }
        modify(Blocked)
        {
            Visible = true;
        }
        addafter("Sales (LCY)")
        {
            field("Address"; Rec."Address")
            {
                ApplicationArea = All;
            }
            field("Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
            }
            field(City; Rec.City)
            {
                ApplicationArea = All;
            }
            field("VAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
            }
            field("Document Sending Profile"; Rec."Document Sending Profile")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter(ReportCustomerPaymentReceipt)
        {
            action("Report Cust. - Bal. to Date with LCY")
            {
                ApplicationArea = All;
                Image = Report;
                Caption = 'Cust. - Bal. to Date with LCY';
                RunObject = report "GOT Cust. - Bal. to Date LCY";
            }
        }
    }

}
#pragma implicitwith restore
