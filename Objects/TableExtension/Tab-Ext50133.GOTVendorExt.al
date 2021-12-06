tableextension 50133 "GOT VendorExt" extends Vendor
{
    // 1150-40 180405 SHTOMA New Function : CreateVendBankAcc
    Procedure CreateVendBankAcc(VPGiroType: Record "PEB VP Giro Type")
    var
        Vendor: Record Vendor;
        VendBankAcc: Record "Vendor Bank Account";
    begin
        IF NOT VendBankAcc.GET("No.", VPGiroType.Code) THEN BEGIN
            VendBankAcc.INIT();
            VendBankAcc.VALIDATE("Vendor No.", "No.");
            VendBankAcc.VALIDATE(Code, VPGiroType.Code);
            VendBankAcc.VALIDATE(Name, VPGiroType.Description);
            VendBankAcc.VALIDATE("PEB Giro Type Code", VPGiroType.Code);
            VendBankAcc.INSERT(TRUE);
        END;
        IF "Preferred Bank Account Code" = '' THEN
            VALIDATE("Preferred Bank Account Code", VendBankAcc.Code);
    end;

}