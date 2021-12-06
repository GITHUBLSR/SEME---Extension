#pragma implicitwith disable
Page 50011 "GOT Vendor Bank Acc. FactBox"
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
                ApplicationArea = Basic;

                trigger OnDrillDown()
                begin
                    VendorBankAccount.SetRange("Vendor No.", Rec."Vendor No.");
                    VendorBankAccount.SetRange(Code, Rec.Code);
                    Page.RunModal(Page::"Vendor Bank Account Card", VendorBankAccount);
                end;
            }
            field(Name; Rec.Name)
            {
                ApplicationArea = Basic;
            }
            field(BankAccountNo; Rec."Bank Account No.")
            {
                ApplicationArea = Basic;
            }
            field(CountryRegionCode; Rec."Country/Region Code")
            {
                ApplicationArea = Basic;
            }
            field(Iban; Rec.Iban)
            {
                ApplicationArea = Basic;
            }
            field(SWIFTCode; Rec."SWIFT Code")
            {
                ApplicationArea = Basic;
            }
            field(GiroTypeCode; Rec."PEB Giro Type Code")
            {
                ApplicationArea = Basic;
            }
            field(BankGiroNo; Rec."PEB Bank Giro No.")
            {
                ApplicationArea = Basic;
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

