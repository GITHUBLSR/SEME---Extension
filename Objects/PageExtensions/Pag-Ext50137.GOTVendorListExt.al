#pragma implicitwith disable
pageextension 50137 "GOT VendorListExt" extends "Vendor List"
{
    layout
    {
        addafter("Balance Due (LCY)")
        {
            field("PEB Registration No."; Rec."Registration Number")
            {
                ApplicationArea = All;
            }
            field("VAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
            }
            //10241 Need to Fix  <<
            // field("Predefined Purch. Code"; Rec."Ex Predefined Purch. Code")
            // {
            //     ApplicationArea = All;
            // }
            // field("Predefined Account"; Rec."Ex Predefined Account")
            // {
            //     ApplicationArea = All;
            // }
            //10241 Need to Fix >>
            field("Preferred Bank Account Code"; Rec."Preferred Bank Account Code")
            {
                ApplicationArea = All;
            }
        }
        addafter(VendorDetailsFactBox)
        {
            part("Vendor Bank Account FactBox"; "GOT Vendor Bank Acc. FactBox")
            {
                ApplicationArea = All;
                Caption = 'Vendor Bank Account FactBox';
                SubPageLink = "Vendor No." = FIELD(UPPERLIMIT("No."));
            }
        }

    }

    actions
    {
        addafter("Vendor - Detail Trial Balance")
        {
            action("GOT Report Vendor - Bal. to Date with LCY")
            {
                ApplicationArea = All;
                Caption = 'Vend. - Bal. to Date with LCY';
                Image = Report;
                RunObject = Report "GOT Vendor - Bal. to Date LCY";
            }
        }
    }

}
#pragma implicitwith restore
