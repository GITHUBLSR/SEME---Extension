#pragma implicitwith disable
pageextension 50130 "GOT GeneralJournalExt" extends "General Journal"
{
    // PEB *** Begin ***
    // PEB0000 Miscellaneous
    // PEB
    //   New fields:
    //    - "Amount (LCY)", Visible=No
    // PEB *** End ***
    // XIKKIH 180613 1150-55 New Field Amount (Group Total Currency Amount)
    layout
    {

        addafter("Bal. Account Name")
        {
            group("Total Currency Amount")
            {
                Caption = 'Total Currency Amount';
                field(TotCurrAmount; GetTotalAmountCurrency() + Rec.Amount - xRec.Amount)
                {
                    ApplicationArea = All;
                    AutoFormatType = 1;
                    Caption = 'Total Currency Amount';
                    Editable = false;
                    ToolTip = 'Specifies the total Currency Amount';
                    //Visible = BalanceVisible;
                }
            }
        }
    }

    var
        TotalAmountCurr: Decimal;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateCurrAmount();
        GetTotalAmountCurrency();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UpdateCurrAmount();
    end;

    procedure UpdateCurrAmount()
    var
        TempGenJnlLine: Record "Gen. Journal Line";
        ShowTotalBalanceCurr: Boolean;
    begin
        //1150-55 >>
        TempGenJnlLine.COPYFILTERS(Rec);
        ShowTotalBalanceCurr := TempGenJnlLine.CALCSUMS(Amount);
        IF ShowTotalBalanceCurr THEN BEGIN
            TotalAmountCurr := TempGenJnlLine.Amount;
            IF Rec."Line No." = 0 THEN
                TotalAmountCurr := TotalAmountCurr + xRec.Amount;
        END;
        //1150-55 <<
    end;

    procedure GetTotalAmountCurrency(): Decimal
    var
        TempGenJnlLine: Record "Gen. Journal Line";
        ShowTotalBalanceCurr: Boolean;
    begin
        //1150-55 >>
        TempGenJnlLine.COPYFILTERS(Rec);
        ShowTotalBalanceCurr := TempGenJnlLine.CALCSUMS(Amount);
        IF ShowTotalBalanceCurr THEN BEGIN
            TotalAmountCurr := TempGenJnlLine.Amount;
            IF Rec."Line No." = 0 THEN
                TotalAmountCurr := TotalAmountCurr + xRec.Amount;
        END;
        //1150-55 <<
    end;
}

#pragma implicitwith restore

