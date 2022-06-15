/// <summary>
/// DR-1611 220614 New Function: R950_OnResourceOnAfterGerRecordOnBeforeTimeSheetHeaderInsert
/// </summary>
codeunit 50206 "GOT SEME Subscriber"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Table, 951, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure OnAfterValidate_JobNo(VAR Rec: Record "Time Sheet Line"; VAR xRec: Record "Time Sheet Line"; CurrFieldNo: Integer)
    begin
        IF xRec."Job No." <> Rec."Job No." THEN
            Rec."Job Task No." := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeInsertGLEntryBuffer', '', false, false)]
    local procedure CU12_OnBeforeInsertGLEntryBuffer(var TempGLEntryBuf: Record "G/L Entry" temporary; var GenJournalLine: Record "Gen. Journal Line"; var BalanceCheckAmount: Decimal; var BalanceCheckAmount2: Decimal; var BalanceCheckAddCurrAmount: Decimal; var BalanceCheckAddCurrAmount2: Decimal; var NextEntryNo: Integer; var TotalAmount: Decimal; var TotalAddCurrAmount: Decimal)
    begin
        IF NOT ((GenJournalLine."Account Type" IN [GenJournalLine."Account Type"::"G/L Account", GenJournalLine."Account Type"::"Bank Account"]) AND (GenJournalLine."Account No." <> '') AND
          (GenJournalLine."Journal Batch Name" <> '') AND (GenJournalLine."Currency Code" <> '')) THEN
            EXIT;

        TempGLEntryBuf.VALIDATE("GOT Currency Code", GenJournalLine."Currency Code");
        TempGLEntryBuf.VALIDATE("GOT Currency Amount", GenJournalLine.Amount);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Customer List", 'OnOpenPageEvent', '', false, false)]
    local procedure P22_HideBlockedCustomers(VAR Rec: Record Customer)
    begin
        Rec.SETFILTER(Blocked, '<>%1', Rec.Blocked::All);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Vendor List", 'OnOpenPageEvent', '', false, false)]
    local procedure P27_HideBlockedVendors(VAR Rec: Record Vendor)
    begin
        Rec.SETFILTER(Blocked, '<>%1', Rec.Blocked::All);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Dimension Values", 'OnOpenPageEvent', '', false, false)]
    local procedure P537_HideBlockedDimValues(VAR Rec: Record "Dimension Value")
    begin
        Rec.SETRANGE(Blocked, FALSE);
    end;
    //DR-1611<<
    [EventSubscriber(ObjectType::Report, Report::"Create Time Sheets", 'OnResourceOnAfterGerRecordOnBeforeTimeSheetHeaderInsert', '', false, false)]
    local procedure R950_OnResourceOnAfterGerRecordOnBeforeTimeSheetHeaderInsert(var TimeSheetHeader: Record "Time Sheet Header"; Resource: Record Resource)
    var
        ResLenErrorLbl: Label 'Resoure No. length should not be more than 16.';
    begin
        IF STRLEN(Resource."No.") > 16 THEN
            ERROR(ResLenErrorLbl);

        TimeSheetHeader."No." := Resource."No." + COPYSTR(FORMAT(DATE2DWY(TimeSheetHeader."Starting Date", 3)), 3) + FORMAT(TimeSheetHeader."Starting Date", 0, '<Week,2>');
    end;
    //DR-1611>>
}