tableextension 50133 "GOT VendorExt" extends Vendor
{
    // 1150-40 180405 SHTOMA New Function : CreateVendBankAcc
    procedure CreateVendBankAcc(VPGiroType: Record "PEB VP Giro Type")
    var

        VendBankAcc: Record "Vendor Bank Account";
    begin
        if not VendBankAcc.GET("No.", VPGiroType.Code) then begin
            VendBankAcc.INIT();
            VendBankAcc.VALIDATE("Vendor No.", "No.");
            VendBankAcc.VALIDATE(Code, VPGiroType.Code);
            VendBankAcc.VALIDATE(Name, VPGiroType.Description);
            VendBankAcc.VALIDATE("PEB Giro Type Code", VPGiroType.Code);
            VendBankAcc.INSERT(true);
        end;
        if "Preferred Bank Account Code" = '' then
            VALIDATE("Preferred Bank Account Code", VendBankAcc.Code);
    end;

}