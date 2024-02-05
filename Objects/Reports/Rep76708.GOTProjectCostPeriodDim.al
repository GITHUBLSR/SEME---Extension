report 76708 "GOT Project Cost/Period Dim"
{
    Caption = 'Project Cost/Period';
    UsageCategory = Administration;
    ApplicationArea = All;
    RDLCLayout = './Layouts/GOTProjectCostPeriodDim.rdl';
    DefaultLayout = RDLC;

    dataset
    {
        dataitem("Analysis View"; "Analysis View")
        {
            RequestFilterFields = "Code";
            column(ReportName; ReportName) { }
            column(CompanyName; CompanyName) { }
            column(BudgetNameFilter; 'Budget Name:' + BudgetNameFilter) { }
            column(PageCap; Page) { }
            column(GLAccount; GLAccountCap) { }
            column(AccountName; AccountName) { }
            column(DocNoCap; DocNo) { }
            column(VendorLbl; VendorLbl) { }
            column(Budget; Budget) { }
            column(TotalBudget; TotalBudget) { }
            column(TotaltprojektkodLbl; TotaltprojektkodLbl) { }
            column(TotaltLbl; TotaltLbl) { }
            column(TodayCap; WeekDay) { }
            // Analysis View Entry<<
            dataitem("Analysis View Entry"; "Analysis View Entry")
            {
                RequestFilterFields = "Dimension 1 Value Code", "Posting Date";
                column(AccNo; "Analysis View Entry"."Account No.") { }
                column(GLAccName; GLAccount.Name) { }
                column(Dimension1Value; "Analysis View Entry"."Dimension 1 Value Code") { }
                column(Dimension2Value; "Analysis View Entry"."Dimension 2 Value Code") { }
                column(GLEntryDocNo; GLEntry."Document No.") { }
                column(BuyFromVendName; PurchInvHeader."Buy-from Vendor Name") { }
                column(Amount; "Analysis View Entry".Amount) { }
                column(Posting_Date; "Posting Date") { }
                column(DimValue1Caption; FieldCaption("Dimension 1 Value Code")) { }
                column(DimValue2Caption; FieldCaption("Dimension 2 Value Code")) { }
                column(AmountCap; FieldCaption(Amount)) { }
                column(Posting_Datep; FieldCaption("Posting Date")) { }
                column(Dim1Name; Dim1Value.Name) { }
                column(AnalysisViewHead; AnalysisViewHead + "Analysis View Entry".GETFILTERS) { }
                column(BudgetProjAmount; BudgetProjAmt) { }

                trigger OnPreDataItem()
                begin
                    FillGLBudgetAmountBuffer();
                end;

                trigger OnAfterGetRecord()
                begin
                    Clear(GLAccount);
                    Clear(GLEntry);
                    Clear(PurchInvHeader);
                    Clear(Dim1Value);
                    Clear(Dim2Value);

                    IF GLAccount.Get("Account No.") THEN;
                    IF GLEntry.Get("Entry No.") THEN;
                    IF Dim1Value.Get("Analysis View"."Dimension 1 Code", "Dimension 1 Value Code") THEN;
                    IF Dim2Value.Get("Analysis View"."Dimension 2 Code", "Dimension 1 Value Code") THEN;

                    IF COMPANYNAME = 'Stena Metall AB' THEN begin
                        IF GLEntry."Source Code" = 'INKÖP' THEN
                            IF PurchInvHeader.Get(GLEntry."Document No.") THEN;
                    end;

                    IF COMPANYNAME = 'Stena Recycling Int AB' THEN begin
                        IF GLEntry."Source Code" = 'PURCHASES' THEN
                            IF PurchInvHeader.Get(GLEntry."Document No.") THEN;
                    end;
                    GetAmountFromBuffer();
                end;


            }

        }

    }


    requestpage
    {
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    // field("Print To Excel"; PrintToExcel)
                    // {
                    // 	ApplicationArea = Basic, Suite;
                    // }
                    field("Budget Name"; BudgetNameFilter)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Budget Name';
                        TableRelation = "G/L Budget Name";
                    }
                }
            }
        }

    }

    local procedure GetAmountFromBuffer()
    begin
        Clear(BudgetProjAmt);

        IF AnalysisViewBudgBuff.Get("Analysis View Entry"."Dimension 1 Value Code") THEN
            BudgetProjAmt := AnalysisViewBudgBuff.Amount;
        ProjectCode := "Analysis View Entry"."Dimension 1 Value Code";
    end;

    local procedure FillGLBudgetAmountBuffer()
    var
        DimensionValue: Record "Dimension Value";
        GLBudgetEntry: Record "G/L Budget Entry";
        BudgetAmount: Decimal;
    begin
        IF BudgetNameFilter <> '' THEN begin
            GLBudgetEntry.SetRange("Budget Name", BudgetNameFilter);
            IF GLBudgetEntry.FindFirst() THEN
                StartDate := GLBudgetEntry.Date;
            EndDate := CalcDate('<11M>', StartDate);
        end else begin
            StartDate := "Analysis View Entry".GetRangeMin("Posting Date");
            EndDate := "Analysis View Entry".GetRangemax("Posting Date");
        end;

        DimensionValue.SetRange("Dimension Code", 'PROJEKT');
        IF DimensionValue.FindSet() THEN begin
            repeat
                Clear(BudgetAmount);
                GLBudgetEntry.Reset();
                GLBudgetEntry.SetRange("Budget Dimension 1 Code", DimensionValue.Code);
                GLBudgetEntry.SetRange(Date, StartDate, EndDate);
                IF GLBudgetEntry.FindSet() THEN
                    repeat
                        BudgetAmount += GLBudgetEntry.Amount;
                    until GLBudgetEntry.Next() = 0;

                AnalysisViewBudgBuff.Init();
                AnalysisViewBudgBuff."Project Code" := DimensionValue.Code;
                AnalysisViewBudgBuff.Amount := BudgetAmount;
                AnalysisViewBudgBuff.Insert();

            until DimensionValue.Next() = 0;
        end;
    end;

    trigger OnInitReport()
    Var
        DateRec: Record Date;
    begin
        if DateRec.Get(DateRec."Period Type"::Date, Today) then
            WeekDay := DateRec."Period Name" + ', ' + FORMAT("today", 18, '<Month Text> <day,2>,<year4>');
    end;

    var
        BudgetNameFilter: Code[10];
        GLAccount: Record "G/L Account";
        GLEntry: Record "G/L Entry";
        Dim1Value: Record "Dimension Value";
        Dim2Value: Record "Dimension Value";
        PurchInvHeader: Record "Purch. Inv. Header";
        DocNo: Label 'Document No.';
        GLAccountCap: Label 'G/L Account No.';
        AccountName: Label 'Account Name';
        VendorLbl: Label 'Vendor';
        ReportHdrLbl: Label 'Project Cost/Period';
        Page: Label 'Page';
        Budget: Label 'Budget Amount';
        TotaltprojektkodLbl: Label 'Totalt projektkod:';
        TotaltLbl: Label 'Totalt:';
        TotalBudget: Label 'Total Budget:';
        ReportName: Label 'Project Cost/Period';
        AnalysisViewHead: Label 'AnalysisViewEntry: ';
        WeekDay: Text;
        //
        GLBudgetEntry: Record "G/L Budget Entry";
        StartDate: Date;
        EndDate: Date;
        AnalysisViewBudgBuff: Record "GOT Analysis View Bud Buffer" temporary;
        BudgetProjAmt: Decimal;
        ProjectCode: Code[20];
        TotalBudgetProjAmt: Decimal;
}