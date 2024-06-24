tableextension 50132 "GOT GLEntryExt" extends "G/L Entry"
{
    // DR-822 180827 SHTOMA New Fields: 76696 - "Currency Amount"
    //                                  76697 - "Currency Code"
    fields
    {
        field(76696; "GOT Currency Amount"; Decimal)
        {
            Caption = 'Currency Amount';
            Description = 'SC0095';
        }
        field(76697; "GOT Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Description = 'SC0095';
            TableRelation = Currency;
        }
    }

    procedure GetCurrencyFactor(): Decimal
    begin
        if "GOT Currency Amount" <> 0 then
            exit(ROUND(Amount / "GOT Currency Amount"));
    end;
}

