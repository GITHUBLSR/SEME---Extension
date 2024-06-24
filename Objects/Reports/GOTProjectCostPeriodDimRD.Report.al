/// <summary>
/// EVSC 42754 240317 BugFIX
/// </summary>
report 50020 "GOT Project Cost/Period Dim RD"
{
    // DR-842 181108 HELOHR Copy of report 76708.
    //                      Adjust execl to R&D.
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Project CostPeriod Dim RD.rdl';

    Caption = 'Project Cost/Period RD';
    ApplicationArea = All;
    UsageCategory = Administration;

    dataset
    {
        dataitem("Analysis View"; "Analysis View")
        {
            RequestFilterFields = "Code";
            column(ReportForNavId_1100560023; 1100560023)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today))
            {
            }
            column(UserId; UserId)
            {
            }
            column(AnalysisViewEntryFilter; "Analysis View Entry".TableCaption + ': ' + "Analysis View Entry".GetFilters)
            {
            }
            column(BudgetNameFilter; 'Budget Name:' + BudgetNameFilter)
            {
            }
            dataitem("Analysis View Entry"; "Analysis View Entry")
            {
                DataItemLink = "Analysis View Code" = field(Code);
                DataItemTableView = where("Dimension 1 Value Code" = filter(<> ''));
                RequestFilterFields = "Dimension 1 Value Code", "Posting Date";
                column(ReportForNavId_1100560000; 1100560000)
                {
                }
                column(AccNo; "Account No.")
                {
                    IncludeCaption = true;
                }
                column(GLAccName; GLAccount.Name)
                {
                }
                column(GLEntryDocNo; GLEntry."Document No.")
                {
                }
                column(BuyFromVendName; PurchInvHeader."Buy-from Vendor Name")
                {
                }
                column(Amount; Amount)
                {
                    IncludeCaption = true;
                }
                column(PostingDate; "Posting Date")
                {
                    IncludeCaption = true;
                }
                column(EntryNo; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(Dimension1Value; "Dimension 1 Value Code")
                {
                    IncludeCaption = true;
                }
                column(Dimension2Value; "Dimension 2 Value Code")
                {
                    IncludeCaption = true;
                }
                column(DimValue1Caption; FieldCaption("Dimension 1 Value Code"))
                {
                }
                column(DimValue2Caption; FieldCaption("Dimension 2 Value Code"))
                {
                }
                column(Dim1Name; Dim1Value.Name)
                {
                }
                column(Dim2Name; Dim2Value.Name)
                {
                }
                column(BudgetProjAmount; BudgetProjAmt)
                {
                }
                column(TotalBudgetProjAmt; TotalBudgetProjAmt)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Clear(GLAccount);
                    Clear(GLEntry);
                    Clear(PurchInvHeader);
                    Clear(Dim1Value);
                    Clear(Dim2Value);

                    if GLEntry.Get("Entry No.") then;
                    if GLAccount.Get("Account No.") then;
                    if Dim1Value.Get("Analysis View"."Dimension 1 Code", "Dimension 1 Value Code") then;
                    if Dim2Value.Get("Analysis View"."Dimension 2 Code", "Dimension 1 Value Code") then;

                    if COMPANYNAME = 'Stena Metall AB' then begin
                        if GLEntry."Source Code" = 'INKÖP' then begin
                            if PurchInvHeader.Get(GLEntry."Document No.") then;
                        end;
                    end;
                    if COMPANYNAME = 'Stena Recycling Int AB' then begin
                        if GLEntry."Source Code" = 'PURCHASES' then begin
                            if PurchInvHeader.Get(GLEntry."Document No.") then;
                        end;
                    end;

                    GetAmountFromBuffer();

                    if PrintToExcel then begin
                        if Dim1ValueCode = '' then
                            MakeExcelDataBodyHeader();
                        if Dim1ValueCode = "Dimension 1 Value Code" then
                            MakeExcelDataBody()
                        else begin
                            MakeExcelDataBodyFooter();
                            MakeExcelDataBodyHeader();
                            MakeExcelDataBody();
                        end;
                    end;
                end;

                trigger OnPostDataItem()
                begin
                    //IF PrintToExcel THEN
                    //MakeExcelDataBodyFooter;
                end;

                trigger OnPreDataItem()
                begin
                    MakeExcelDataHeader();
                    SetCurrentkey("Dimension 1 Value Code");
                end;
            }

            trigger OnPostDataItem()
            begin
                //MakeLastSumFooter;
            end;

            trigger OnPreDataItem()
            begin
                ChkDimOnAnalysisView();
                FillGLBudgetAmountBuffer();
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    field("Print To Excel"; PrintToExcel)
                    {
                        ApplicationArea = Basic, Suite;
                    }
                    field("Budget Name"; BudgetNameFilter)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Budget Name';
                        TableRelation = "G/L Budget Name";
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        GLAccount = 'G/L Account No.';
        AccountName = 'Account Name';
        DocNo = 'Document No.';
        VendorLbl = 'Vendor';
        ReportHdrLbl = 'Project Cost/Period';
        Page = 'Page';
        Budget = 'Budget Amount';
        TotaltprojektkodLbl = 'Totalt projektkod: ';
        TotaltLbl = 'Totalt: ';
        TotalBudget = 'Total Budget:';
    }

    trigger OnPostReport()
    begin
        if PrintToExcel then
            CreateExcelBook();
    end;

    trigger OnPreReport()
    begin
        ExcelBuffer.DeleteAll();
    end;

    var
        Dim1Value: Record "Dimension Value";

        Dim2Value: Record "Dimension Value";
        ExcelBuffer: Record "Excel Buffer" temporary;
        GLAccount: Record "G/L Account";

        GLEntry: Record "G/L Entry";
        AnalysisViewBudgBuff: Record "GOT Analysis View Bud Buffer" temporary;
        PurchInvHeader: Record "Purch. Inv. Header";
        PrintToExcel: Boolean;
        BudgetNameFilter: Code[10];
        Dim1ValueCode: Code[20];
        ProjectCode: Code[20];
        EndDate: Date;
        StartDate: Date;

        BudgetProjAmt: Decimal;

        TotalBudgetProjAmt: Decimal;
        Totaltprojekt: Decimal;
        Text005: Label 'Account Name';
        Text009: Label 'Budget Amount';

        Text013: Label 'Date';
        Text006: Label 'Document No.';
        Text004: Label 'G/L Account No.';
        Text008: Label 'Project Cost/Period';
        Text014: Label 'Project Name';

        Text007: Label 'Vendor';
        Text001: Label 'You must select an Analysis View.';

    local procedure ChkDimOnAnalysisView()
    var
        AnalysisView: Record "Analysis View";
    begin
        if "Analysis View".GetFilter(Code) = '' then
            Error(Text001);

        AnalysisView.SetFilter(Code, "Analysis View".GetFilter(Code));
        if AnalysisView.FindFirst() then begin
            AnalysisView.TestField("Dimension 1 Code", 'PROJEKT');
            AnalysisView.TestField("Dimension 2 Code", 'AVDELNINGAR');
        end;
    end;

    local procedure FillGLBudgetAmountBuffer()
    var
        GLBudgetEntry: Record "G/L Budget Entry";
        DimensionValue: Record "Dimension Value";
        BudgetAmount: Decimal;
    begin
        if BudgetNameFilter <> '' then begin
            GLBudgetEntry.SetRange("Budget Name", BudgetNameFilter);
            if GLBudgetEntry.FindFirst() then
                StartDate := GLBudgetEntry.Date;
            EndDate := CalcDate('<11M>', StartDate);
        end else begin
            StartDate := "Analysis View Entry".GetRangeMin("Posting Date");
            EndDate := "Analysis View Entry".GetRangemax("Posting Date");
        end;

        DimensionValue.SetRange("Dimension Code", 'PROJEKT');
        if DimensionValue.FindSet() then begin
            repeat
                Clear(BudgetAmount);
                GLBudgetEntry.Reset();
                GLBudgetEntry.SetRange("Budget Dimension 1 Code", DimensionValue.Code);
                GLBudgetEntry.SetRange(Date, StartDate, EndDate);
                if GLBudgetEntry.FindSet() then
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

    local procedure GetAmountFromBuffer()
    begin
        Clear(BudgetProjAmt);

        if AnalysisViewBudgBuff.Get("Analysis View Entry"."Dimension 1 Value Code") then
            BudgetProjAmt := AnalysisViewBudgBuff.Amount;

        if ProjectCode <> "Analysis View Entry"."Dimension 1 Value Code" then
            TotalBudgetProjAmt += BudgetProjAmt;

        ProjectCode := "Analysis View Entry"."Dimension 1 Value Code";
    end;

    local procedure MakeExcelDataHeader()
    begin
        ExcelBuffer.AddColumn(Text008, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn("Analysis View Entry".TableCaption + ':', false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn("Analysis View Entry".GetFilters, false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn('', false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn('', false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn('', false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Text013, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Format(Today), false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.NewRow();
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn(Text004, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Text005, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn("Analysis View Entry".FieldCaption("Dimension 2 Value Code"), false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Text006, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Text007, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn("Analysis View Entry".FieldCaption(Amount), false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn("Analysis View Entry".FieldCaption("Posting Date"), false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        //New
        ExcelBuffer.AddColumn("Analysis View Entry".FieldCaption("Dimension 1 Value Code"), false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Text014, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Text009, false, '', true, false, false, '', ExcelBuffer."cell type"::Text);
        //
    end;

    local procedure MakeExcelDataBody()
    begin
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn("Analysis View Entry"."Account No.", false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(GLAccount.Name, false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn("Analysis View Entry"."Dimension 2 Value Code", false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(GLEntry."Document No.", false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(PurchInvHeader."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        //42754<<
        //ExcelBuffer.AddColumn("Analysis View Entry".Amount, false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn("Analysis View Entry".Amount, false, '', false, false, false, '', ExcelBuffer."cell type"::Number);
        //42754>>
        ExcelBuffer.AddColumn("Analysis View Entry"."Posting Date", false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        //New
        ExcelBuffer.AddColumn("Analysis View Entry"."Dimension 1 Value Code", false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(Dim1Value.Name, false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        //42754<<
        //ExcelBuffer.AddColumn(BudgetProjAmt, false, '', false, false, false, '', ExcelBuffer."cell type"::Text);
        ExcelBuffer.AddColumn(BudgetProjAmt, false, '', false, false, false, '', ExcelBuffer."cell type"::Number);
        //42754>>
        //
        Totaltprojekt += "Analysis View Entry".Amount;

    end;

    local procedure MakeExcelDataBodyHeader()
    begin
        //WITH "Analysis View Entry" DO BEGIN
        //ExcelBuffer.NewRow;
        //ExcelBuffer.AddColumn(FIELDCAPTION("Dimension 1 Value Code"),FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn("Dimension 1 Value Code",FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(Dim1Value.Name,FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //BudgetAmount := BudgetProjAmt;
        //Dim1ValueCode := "Dimension 1 Value Code";
        //END;
    end;

    local procedure MakeExcelDataBodyFooter()
    begin
        //WITH "Analysis View Entry" DO BEGIN
        //ExcelBuffer.NewRow;
        //ExcelBuffer.AddColumn(Text009,FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(BudgetAmount,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(Text010,FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(Totaltprojekt,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //TotalAmount += Totaltprojekt;
        //TotalBudgetAmount += BudgetAmount;
        //CLEAR(Totaltprojekt);
        //CLEAR(BudgetAmount);
        //END;
    end;

    local procedure MakeLastSumFooter()
    var
    begin
        //ExcelBuffer.NewRow;
        //ExcelBuffer.AddColumn(Text012,FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(TotalBudgetAmount,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(Text011,FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
        //ExcelBuffer.AddColumn(TotalAmount,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuffer."Cell Type"::Text);
    end;

    local procedure CreateExcelBook()
    begin
        //ExcelBuffer.CreateBookAndOpenExcel('', Text003, '', '', UserId);
        ExcelBuffer.CreateNewBook('Project Cost Period RD');
        ExcelBuffer.WriteSheet('Project Cost/Period RD', CompanyName, UserID);
        ExcelBuffer.CloseBook();
        ExcelBuffer.OpenExcel();
    end;
}

