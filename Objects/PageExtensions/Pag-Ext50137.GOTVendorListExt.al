pageextension 50137 "GOT VendorListExt" extends "Vendor List"
{
    layout
    {
        addafter("Balance Due (LCY)")
        {
            field("PEB Registration No."; "PEB Registration No.")
            {
                ApplicationArea = All;
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
                ApplicationArea = All;
            }
            field("Predefined Purch. Code"; "Ex Predefined Purch. Code")
            {
                ApplicationArea = All;
            }
            field("Predefined Account"; "Ex Predefined Account")
            {
                ApplicationArea = All;
            }
            field("Preferred Bank Account Code"; "Preferred Bank Account Code")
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