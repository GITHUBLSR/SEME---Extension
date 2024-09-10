report 76712 "new PEB General Ledger"
{
    Caption = ' nEW General Ledger';
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/TEST.rdl';
    UsageCategory = None;
    dataset
    {
        dataitem(HeaderInfo; Integer)
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;
            column(Header_ID; 1)
            {
            }
            column(FontSizeBoddy; 7)
            {
            }
            column(FormatAmount; '#,##0.00')
            {
            }
            column(HeaderCaption; ReportCaptionLbl)
            {
            }
            column(DateTimeString; DateTimeString)
            {

            }
            column(COMPANYNAME; CompanyProperty.DisplayName())
            {
            }
            column(PeriodText; BaseReportsGLAcc.GetPeriodFilter())
            {
            }
            column(UserId; BaseReportsGLAcc.GetUserID())
            {
            }
            column(PageNoCaption; BaseReportsGLAcc.GetPageNoCaption())
            {
            }
            column(RecordFilter; BaseReportsGLAcc.GetRecordFilter())
            {
            }
            column(GLEntryRecordFilter; BaseReportsGLEntry.GetRecordFilter())
            {
            }
            column(DimRecordFilter; DimFilterString)
            {
            }

            column(Cap01; GLDateCaptionLbl)
            {
            }
            column(Cap02; GLDocumentNoCaptionLbl)
            {
            }
            column(Cap03; GLDescriptionCaptionLbl)
            {
            }
            column(Cap04; Dim1Cap)
            {
            }
            column(Cap05; Dim2Cap)
            {
            }
            column(Cap06; GLAmountCaptionLbl)
            {
            }
            column(Cap07; GLBalCaptionLbl)
            {
            }
            column(Cap08; GLEntryNoCaptionLbl)
            {
            }
        }
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = where("Account Type" = const(Posting));
            RequestFilterFields = "No.", Name;
            column(GLAccount_ID; 1)
            {
            }
            column(GLAcc_No; "No.")
            {
            }
            column(GLAcc_Name; Name)
            {
            }
            column(StartBalance; StartBalance)
            {
                AutoFormatType = 1;
            }
            dataitem("G/L Entry"; "G/L Entry")
            {
                DataItemLink = "G/L Account No." = field("No.");
                DataItemLinkReference = "G/L Account";
                DataItemTableView = sorting("G/L Account No.", "Posting Date");
                RequestFilterFields = "Posting Date";
                column(GLEntry_ID; 1)
                {
                }
                column(GLEntry_PostingDate; Format("Posting Date"))
                {
                }
                column(GLEntry_DocumentNo; "Document No.")
                {
                }
                column(GLEntry_Description; Description)
                {
                }
                column(GLEntry_Dim1; "Global Dimension 1 Code")
                {
                }
                column(GLEntry_Dim2; "Global Dimension 2 Code")
                {
                }
                column(GLEntry_Amount; Amount)
                {
                }
                column(GLBalance; GLBalance)
                {
                    AutoFormatType = 1;
                }
                column(GLEntry_EntryNo; "Entry No.")
                {
                }
                column(SourceName; DimOrSourceName)
                {
                }


                trigger OnAfterGetRecord();
                var
                    DimSetEntry: Record "Dimension Set Entry";
                begin

                    GLBalance := GLBalance + Amount;



                end;

                trigger OnPreDataItem();

                begin
                    GLBalance := StartBalance;
                    SetDimFilterOnGLEntry(1, "G/L Entry", SetDim1Filter);
                    SetDimFilterOnGLEntry(2, "G/L Entry", SetDim2Filter);
                    SetDimFilterOnGLEntry(3, "G/L Entry", SetDim3Filter);


                end;
            }

            trigger OnAfterGetRecord();
            begin
                StartBalance := 0;
                if GLDateFilter <> '' then begin
                    GLEntry.Reset();
                    GLEntry.SetCurrentKey("G/L Account No.", "Business Unit Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
                    GLEntry.SetRange("G/L Account No.", "No.");
                    CopyFilter("Business Unit Filter", GLEntry."Business Unit Code");
                    SetDimFilterOnGLEntry(1, GLEntry, SetDim1Filter);
                    SetDimFilterOnGLEntry(2, GLEntry, SetDim2Filter);
                    SetDimFilterOnGLEntry(3, GLEntry, SetDim3Filter);

                    GLEntry.SetFilter("Posting Date", GLDateFilter);
                    GLEntry.SetRange("Posting Date", 0D, ClosingDate(GLEntry.GetRangeMin("Posting Date") - 1));
                    GLEntry.CalcSums(Amount);
                    StartBalance := GLEntry.Amount;
                end;
                if StartBalance = 0 then begin
                    GLEntry.Reset();
                    GLEntry.SetCurrentKey("G/L Account No.", "Business Unit Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
                    GLEntry.SetRange("G/L Account No.", "No.");
                    CopyFilter("Business Unit Filter", GLEntry."Business Unit Code");
                    SetDimFilterOnGLEntry(1, GLEntry, SetDim1Filter);
                    SetDimFilterOnGLEntry(2, GLEntry, SetDim2Filter);
                    SetDimFilterOnGLEntry(3, GLEntry, SetDim3Filter);

                    GLEntry.SetFilter("Posting Date", GLDateFilter);
                    if GLEntry.IsEmpty() then
                        CurrReport.Skip();
                end;

                GetTranslatedDecForGLAccount("G/L Account"."No.", "G/L Account".Name);
            end;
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
                    Caption = 'Options';
                    field(ShowSourceName; SetShowDimOrSourceName)
                    {
                        ApplicationArea = All;
                        Caption = 'Show';
                        OptionCaption = 'Dimension 1 and 2,Extended Dimensions,Source Name';
                        ToolTip = 'Show either the global dimensions, extended dimsensions or source names';
                    }
                    group(DimensionFilter)
                    {
                        Caption = 'Dimension Filter';

                        field(Dim1Filter; SetDim1Filter)
                        {
                            ApplicationArea = Dimensions;
                            CaptionClass = '1,3,1';
                            ToolTip = 'Specifies by which global dimension data is shown. Global dimensions are the dimensions that you analyze most frequently. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                            Visible = DimVisible1;

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                DimensionValue: Record "Dimension Value";
                            begin
                                exit(DimensionValue.LookUpDimFilter(GLSetup."Global Dimension 1 Code", Text));
                            end;
                        }
                        field(Dim2Filter; SetDim2Filter)
                        {
                            ApplicationArea = Dimensions;
                            CaptionClass = '1,3,2';
                            ToolTip = 'Specifies by which global dimension data is shown. Global dimensions are the dimensions that you analyze most frequently. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                            Visible = DimVisible2;

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                DimensionValue: Record "Dimension Value";
                            begin
                                exit(DimensionValue.LookUpDimFilter(GLSetup."Global Dimension 2 Code", Text));
                            end;
                        }
                        field(Dim3Filter; SetDim3Filter)
                        {
                            ApplicationArea = Dimensions;
                            CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 3 Code";
                            ToolTip = 'Specifies by which dimension data is shown.';
                            Visible = DimVisible3;

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                DimensionValue: Record "Dimension Value";
                            begin
                                exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 3 Code", Text));
                            end;
                        }


                    }
                }
            }
        }
    }
    trigger OnInitReport()
    begin
        SetDimensionsVisibility();
    end;

    trigger OnPreReport();
    begin
        if "G/L Entry".GetFilter("Posting Date") <> '' then
            "G/L Account".SetFilter("Date Filter", "G/L Entry".GetFilter("Posting Date"));
        "G/L Entry".SetRange("Posting Date");
        RecRef.GetTable("G/L Account");
        BaseReportsGLAcc.SetRecFiltersForReport(RecRef);
        GLDateFilter := CopyStr("G/L Account".GetFilter("Date Filter"), 1, 30);
        DateTimeString := Format(Today()) + ' ' + Format(Time());

        "G/L Entry".SetAutoCalcFields("Shortcut Dimension 3 Code", "Shortcut Dimension 4 Code", "Shortcut Dimension 5 Code", "Shortcut Dimension 6 Code", "Shortcut Dimension 7 Code", "Shortcut Dimension 8 Code");
        DimFilterString := CreateDimFilterString(SetDim1Filter, SetDim2Filter, SetDim3Filter);
        RecRef.GetTable("G/L Entry");
        BaseReportsGLEntry.SetRecFiltersForReport(RecRef);

        case SetShowDimOrSourceName of
            SetShowDimOrSourceName::"Dimension 1 and 2":
                begin
                    Dim1Cap := CaptionClassTranslate('1,1,1');
                    Dim2Cap := CaptionClassTranslate('1,1,2');
                    Dim3Cap := CaptionClassTranslate('1,1,3');
                end;
            SetShowDimOrSourceName::"Extended Dimensions":
                begin
                    Dim1Cap := ExtendedDimensionsLbl;
                end;
            SetShowDimOrSourceName::SourceName:
                begin
                    Dim1Cap := SourceNameLbl;
                    Dim2Cap := '';
                end;
        end;
    end;

    local procedure SetDimensionsVisibility()
    var
        DimMgt: Codeunit DimensionManagement;
        Blank: Boolean;
    begin
        GLSetup.Get();

        DimVisible1 := false;
        DimVisible2 := false;
        DimVisible3 := false;


        DimMgt.UseShortcutDims(
          DimVisible1, DimVisible2, DimVisible3, Blank, Blank, Blank, Blank, Blank);

        Clear(DimMgt);
    end;

    local procedure SetDimFilterOnGLEntry(DimNo: Integer; var GLEntry: Record "G/L Entry"; DimFilter: Text)
    begin
        if DimFilter = '' then
            exit;

        case DimNo of
            1:
                GLEntry.SetFilter("Global Dimension 1 Code", DimFilter);
            2:
                GLEntry.SetFilter("Global Dimension 2 Code", DimFilter);
            3:
                GLEntry.SetFilter("Shortcut Dimension 3 Code", DimFilter);

        end;

    end;



    local procedure CreateGLEntryDimString(GLEntry: Record "G/L Entry") DimOrSourceName: Text
    begin
        DimOrSourceName := '';
        if GLEntry."Global Dimension 1 Code" <> '' then
            DimOrSourceName := GLEntry."Global Dimension 1 Code";
        if GLEntry."Global Dimension 2 Code" <> '' then
            DimOrSourceName := DimOrSourceName + ',' + GLEntry."Global Dimension 2 Code";
        if GLEntry."Shortcut Dimension 3 Code" <> '' then
            DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 3 Code";
        DimOrSourceName := DelChr(DimOrSourceName, '<', ',');
        exit(DimOrSourceName);
    end;

    local procedure CreateDimFilterString(SetDim1Filter: Text; SetDim2Filter: Text; SetDim3Filter: Text) DimFilterString: Text;
    var
        Dimension: Record Dimension;
    begin
        if Dimension.Get(GLSetup."Global Dimension 1 Code") then begin
            if SetDim1Filter <> '' then
                DimFilterString := Dimension.GetMLFilterCaption(GlobalLanguage()) + ':' + UpperCase(SetDim1Filter);
        end;
        if Dimension.Get(GLSetup."Global Dimension 2 Code") then begin
            if SetDim2Filter <> '' then
                DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim2Filter);
        end;
        if Dimension.Get(GLSetup."Shortcut Dimension 3 Code") then begin
            if SetDim3Filter <> '' then
                DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim3Filter);
        end;


        if DimFilterString <> '' then begin
            DimFilterString := DelChr(DimFilterString, '<', ',');
            DimFilterString := Dimension.TableCaption + ' ' + FilterCaptionLbl + ': ' + DimFilterString;
        end;
    end;

    var
        GLEntry: Record "G/L Entry";
        GLSetup: Record "General Ledger Setup";

        BaseReportsGLAcc: Codeunit "PEB BaseReports";
        BaseReportsGLEntry: Codeunit "PEB BaseReports";
        BaseTables: Codeunit "PEB BaseTables";
        TextLanguageMgt: Codeunit "PEB Text Language Mgt.";
        RecRef: RecordRef;
        DimVisible1: Boolean;
        DimVisible2: Boolean;
        DimVisible3: Boolean;


        GLBalance: Decimal;
        StartBalance: Decimal;
        ExtendedDimensionsLbl: Label 'Dimensions';
        FilterCaptionLbl: Label 'Filter';
        GLAmountCaptionLbl: Label 'Amount';
        GLBalCaptionLbl: Label 'Balance';
        GLDateCaptionLbl: Label 'Date';
        GLDescriptionCaptionLbl: Label 'Description';
        GLDocumentNoCaptionLbl: Label 'Document No';
        GLEntryNoCaptionLbl: Label 'Entry No';
        ReportCaptionLbl: Label 'General Ledger';
        SourceNameLbl: Label 'Source Name';
        SetShowDimOrSourceName: Option "Dimension 1 and 2","Extended Dimensions",SourceName;
        DateTimeString: Text;
        Dim1Cap: Text;
        Dim2Cap: Text;
        Dim3Cap: Text;//SC<<
        DimFilterString: Text;
        DimOrSourceName: Text;
        SetDim1Filter: Text;
        SetDim2Filter: Text;
        SetDim3Filter: Text;
        GLDateFilter: Text[30];


    internal procedure GetTranslatedDecForGLAccount(pAccountNo: Code[20]; var pvDescription: Text[100]);
    var
        Language: Record Language;
        DocText: Record "PEB Translation Texts-2";
        PEBTxtLangMgt: Codeunit "PEB Text Language Mgt.";

    begin
        if GlobalLanguage() = GetLocalLanguageWinID() then
            exit;

        Language.Reset();
        Language.SetRange("Windows Language ID", GlobalLanguage());
        if Language.FindFirst() then
            pvDescription := CopyStr(PEBTxtLangMgt.TableTranslations(DocText.Type::"G/L Account", Language.Code, pAccountNo, CopyStr(pvDescription, 1, 100)), 1, 100);
    end;

    internal procedure GetLocalLanguageWinID(): Integer;
    var
        SweBaseSetup: Record "PEB SweBase Setup";
        BaseReports: Codeunit "PEB BaseReports";
    begin
        SweBaseSetup.GetRec();
        exit(BaseReports.GetLanguageID(SweBaseSetup."Local Language for Documents"));
    end;

    internal procedure GetSourceName(pGLEntry: Record "G/L Entry"): Text;
    var
        BankAccount: Record "Bank Account";
        Customer: Record Customer;
        Employee: Record Employee;
        FixedAsset: Record "Fixed Asset";
        Vendor: Record Vendor;
    begin
        if not SweBaseFunctionIsActive('PEB0092') then
            exit;

        case pGLEntry."Source Type" of
            pGLEntry."Source Type"::Vendor:
                if Vendor.Get(pGLEntry."Source No.") then
                    exit(Vendor.Name);
            pGLEntry."Source Type"::Customer:
                if Customer.Get(pGLEntry."Source No.") then
                    exit(Customer.Name);
            pGLEntry."Source Type"::"Bank Account":
                if BankAccount.Get(pGLEntry."Source No.") then
                    exit(BankAccount.Name);
            pGLEntry."Source Type"::"Fixed Asset":
                if FixedAsset.Get(pGLEntry."Source No.") then
                    exit(FixedAsset.Description);
            pGLEntry."Source Type"::Employee:
                if Employee.Get(pGLEntry."Source No.") then
                    exit(Employee.FullName());
        end;
        exit('');
    end;

    internal procedure SweBaseFunctionIsActive(PEBCode: Code[10]): Boolean;
    var
        DeactivateSweBaseFunction: Record "PEB Deactivate SweBase Func.";
    begin
        DeactivateSweBaseFunction.Reset();
        DeactivateSweBaseFunction.SetRange(Code, PEBCode);

        exit(DeactivateSweBaseFunction.IsEmpty());
    end;
}