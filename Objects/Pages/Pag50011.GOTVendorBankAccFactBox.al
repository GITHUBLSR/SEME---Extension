#pragma implicitwith disable
page 50011 "GOT Vendor Bank Acc. FactBox"
{
    // XIKKIH 180307 new Page

    Caption = 'Vendor Bank Account';
    PageType = CardPart;
    SourceTable = "Vendor Bank Account";

    layout
    {
        area(content)
        {
            field("Code"; Rec.Code)
            {
                ApplicationArea = Basic, Suite;

                trigger OnDrillDown()
                begin
                    VendorBankAccount.SetRange("Vendor No.", Rec."Vendor No.");
                    VendorBankAccount.SetRange(Code, Rec.Code);
                    Page.RunModal(Page::"Vendor Bank Account Card", VendorBankAccount);
                end;
            }
            field(Name; Rec.Name)
            {
                ApplicationArea = Basic, Suite;
            }
            field(BankAccountNo; Rec."Bank Account No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field(CountryRegionCode; Rec."Country/Region Code")
            {
                ApplicationArea = Basic, Suite;
            }
            field(Iban; Rec.Iban)
            {
                ApplicationArea = Basic, Suite;
            }
            field(SWIFTCode; Rec."SWIFT Code")
            {
                ApplicationArea = Basic, Suite;
            }
            field(GiroTypeCode; Rec."PEB Giro Type Code")
            {
                ApplicationArea = Basic, Suite;
            }
            field(BankGiroNo; Rec."PEB Bank Giro No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
    }

    var
        VendorBankAccount: Record "Vendor Bank Account";
}

#pragma implicitwith restore

