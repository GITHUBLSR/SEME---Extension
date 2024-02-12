#pragma implicitwith disable
pageextension 50129 "GOT VendorCardExt" extends "Vendor Card"
{
    layout
    {
        modify("Preferred Bank Account Code")
        {
            Visible = False;
        }
        // Add changes to page layout here
        addafter("Preferred Bank Account Code")
        {
            field("Preferred Bank Account Code "; Rec."Preferred Bank Account Code")
            {
                ApplicationArea = All;
                trigger OnAssistEdit()
                var
                    VPGiroType: Record "PEB VP Giro Type";
                begin
                    //1150-40>>
                    IF PAGE.RUNMODAL(PAGE::"PEB VP Giro Type List", VPGiroType) = ACTION::LookupOK THEN
                        Rec.CreateVendBankAcc(VPGiroType);
                    //1150-40<<
                end;

            }
        }

    }

}
#pragma implicitwith restore
