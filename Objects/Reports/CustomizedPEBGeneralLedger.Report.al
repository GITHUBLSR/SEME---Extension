report 76719 "Customized PEB General Ledger"
{
    ApplicationArea = All;
    Caption = 'Customized PEB General Ledger';
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/GeneralLedger.rdl';
    UsageCategory = ReportsAndAnalysis;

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
            //SC<< Added caption for the third dimension
            column(Cap06; Dim3Cap)
            {
            }
            //SC>>
            //SC<< Added captions for separate debit and credit columns
            column(Cap07; GLDebitAmountCaptionLbl)
            {
            }
            column(Cap08; GLCreditAmountCaptionLbl)
            {
            }
            //SC>>
            column(Cap09; GLBalCaptionLbl)
            {
            }
            column(Cap10; GLEntryNoCaptionLbl)
            {
            }
            //SC<< Added caption for vendor name column
            column(Cap11; VendorNameCaptionLbl)
            {
            }
            //SC>>
        }
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = where("Account Type" = const(Posting));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Search Name", "Income/Balance", "Debit/Credit", "Date Filter", "Global Dimension 1 Filter", "Global Dimension 2 Filter";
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
                column(GLEntry_Dim1; c_DimensionValue1)
                {
                }
                column(GLEntry_Dim2; c_DimensionValue2)
                {
                }
                //SC<< Added column for third dimension
                column(GLEntry_Dim3; c_DimensionValue3)
                {
                }
                //SC>>
                //SC<< Added separate columns for debit and credit amounts
                column(GLEntry_DebitAmount; "Debit Amount")
                {
                }
                column(GLEntry_CreditAmount; "Credit Amount")
                {
                }
                //SC>>
                column(GLBalance; GLBalance)
                {
                    AutoFormatType = 1;
                }
                column(GLEntry_EntryNo; "Entry No.")
                {
                }
                //SC<< Added column for vendor name
                column(VendorName; t_Name)
                {
                }
                column(ShowSourceName; ShowSourceName)
                {
                }
                column(GLEntry_Amount; Amount)
                {
                }
                column(SourceName; DimOrSourceName)
                {
                }
                //SC>>

                trigger OnAfterGetRecord();
                var
                    DimSetEntry: Record "Dimension Set Entry";
                begin
                    GLBalance := GLBalance + Amount;

                    //SC<< Added logic to retrieve dimension values
                    Clear(c_DimensionValue1);
                    Clear(c_DimensionValue2);
                    Clear(c_DimensionValue3);
                    if c_Dimension1 <> '' then begin
                        if DimSetEntry.Get("Dimension Set ID", c_Dimension1) then
                            c_DimensionValue1 := DimSetEntry."Dimension Value Code";
                    end;

                    if c_Dimension2 <> '' then begin
                        if DimSetEntry.Get("Dimension Set ID", c_Dimension2) then
                            c_DimensionValue2 := DimSetEntry."Dimension Value Code";
                    end;

                    if c_Dimension3 <> '' then begin
                        if DimSetEntry.Get("Dimension Set ID", c_Dimension3) then
                            c_DimensionValue3 := DimSetEntry."Dimension Value Code";
                    end;
                    //SC>>

                    //SC<< Added logic to retrieve vendor name
                    t_Name := '';
                    if "Source Type" = "Source Type"::Vendor then begin
                        if r_Vendor.Get("Source No.") then
                            t_Name := r_Vendor.Name
                        else
                            t_Name := '';
                    end;
                    ShowSourceName := "Source Type" = "Source Type"::Vendor;
                    DimOrSourceName := GetSourceName("G/L Entry");

                    //SC>>

                    //SC<< Added logic to handle closing entries
                    if ("Posting Date" = ClosingDate("Posting Date")) and not PrintClosingEntries then
                        CurrReport.Skip();
                    //SC>>
                end;

                trigger OnPreDataItem();
                begin
                    GLBalance := StartBalance;
                    //SC<< Added filters for dimensions
                    SetFilter("Global Dimension 1 Code", SetDim1Filter);
                    SetFilter("Global Dimension 2 Code", SetDim2Filter);
                    SetFilter("Shortcut Dimension 3 Code", SetDim3Filter);
                    //SC>>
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
                    //SC<< Added filters for dimensions
                    GLEntry.SetFilter("Global Dimension 1 Code", SetDim1Filter);
                    GLEntry.SetFilter("Global Dimension 2 Code", SetDim2Filter);
                    GLEntry.SetFilter("Shortcut Dimension 3 Code", SetDim3Filter);
                    //SC>>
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
                    //SC<< Added filters for dimensions
                    GLEntry.SetFilter("Global Dimension 1 Code", SetDim1Filter);
                    GLEntry.SetFilter("Global Dimension 2 Code", SetDim2Filter);
                    GLEntry.SetFilter("Shortcut Dimension 3 Code", SetDim3Filter);
                    //SC>>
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
                    //SC<< Added new options for customization
                    field(PrintOnlyOnePerPage; PrintOnlyOnePerPage)
                    {
                        ApplicationArea = All;
                        Caption = 'New Page per G/L Acc.';
                    }
                    field(PrintAllHavingBal; PrintAllHavingBal)
                    {
                        ApplicationArea = All;
                        Caption = 'Include G/L Accs. That Have a Balance Only';
                    }
                    field(PrintClosingEntries; PrintClosingEntries)
                    {
                        ApplicationArea = All;
                        Caption = 'Include Closing Entries Within the Period';
                    }
                    field(c_Dimension1; c_Dimension1)
                    {
                        ApplicationArea = All;
                        Caption = 'Dimension 1';
                        TableRelation = Dimension;
                    }
                    field(c_Dimension2; c_Dimension2)
                    {
                        ApplicationArea = All;
                        Caption = 'Dimension 2';
                        TableRelation = Dimension;
                    }
                    field(c_Dimension3; c_Dimension3)
                    {
                        ApplicationArea = All;
                        Caption = 'Dimension 3';
                        TableRelation = Dimension;
                    }
                    field(ShowSourceName; SetShowDimOrSourceName)
                    {
                        ApplicationArea = All;
                        Caption = 'Show';
                        OptionCaption = 'Dimension 1 and 2,Extended Dimensions,Source Name';
                        ToolTip = 'Show either the global dimensions, extended dimensions or source names';
                    }

                    //SC>>
                }
            }
        }
    }

    trigger OnInitReport()
    begin
        GLSetup.Get();
    end;

    trigger OnPreReport()
    begin
        GLFilter := "G/L Account".GetFilters();
        GLDateFilter := "G/L Account".GetFilter("Date Filter");
        DateTimeString := Format(Today()) + ' ' + Format(Time());

        DimFilterString := CreateDimFilterString();

        //SC<< Added captions for customizable dimensions
        Dim1Cap := CaptionClassTranslate('1,6,' + c_Dimension1);
        Dim2Cap := CaptionClassTranslate('1,6,' + c_Dimension2);
        Dim3Cap := CaptionClassTranslate('1,6,' + c_Dimension3);
        //SC>>
        Case SetShowDimOrSourceName of
            SetShowDimOrSourceName::"Dimension 1 and 2":
                begin
                    Dim1Cap := CaptionClassTranslate('1,1,1');
                    Dim2Cap := CaptionClassTranslate('1,1,2');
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

    var
        GLEntry: Record "G/L Entry";
        GLSetup: Record "General Ledger Setup";
        r_Vendor: Record Vendor; //SC
        BaseReportsGLAcc: Codeunit "PEB BaseReports";
        BaseReportsGLEntry: Codeunit "PEB BaseReports";
        PrintAllHavingBal: Boolean; //SC
        PrintClosingEntries: Boolean; //SC
        PrintOnlyOnePerPage: Boolean; //SC
        ShowSourceName: Boolean; //SC
        c_Dimension1: Code[20]; //SC
        c_Dimension2: Code[20]; //SC
        c_Dimension3: Code[20]; //SC
        c_DimensionValue1: Code[20]; //SC
        c_DimensionValue2: Code[20]; //SC
        c_DimensionValue3: Code[20]; //SC
        GLBalance: Decimal;
        StartBalance: Decimal;
        ExtendedDimensionsLbl: Label 'Dimensions';//SC
        GLBalCaptionLbl: Label 'Balance';
        GLCreditAmountCaptionLbl: Label 'Credit Amount'; //SC
        GLDateCaptionLbl: Label 'Date';
        GLDebitAmountCaptionLbl: Label 'Debit Amount'; //SC
        GLDescriptionCaptionLbl: Label 'Description';
        GLDocumentNoCaptionLbl: Label 'Document No';
        GLEntryNoCaptionLbl: Label 'Entry No';
        ReportCaptionLbl: Label 'Customized General Ledger';
        SourceNameLbl: Label 'Source Name';//SC
        VendorNameCaptionLbl: Label 'Vendor Name'; //SC
        SetShowDimOrSourceName: Option "Dimension 1 and 2","Extended Dimensions",SourceName;//SC
        DateTimeString: Text;
        Dim1Cap: Text; //SC
        Dim2Cap: Text; //SC
        Dim3Cap: Text; //SC
        DimFilterString: Text;
        DimOrSourceName: Text;//SC
        SetDim1Filter: Text; //SC
        SetDim2Filter: Text; //SC
        SetDim3Filter: Text; //SC
        GLDateFilter: Text[30];

        t_Name: Text[100]; //SC
        GLFilter: Text[250];

    local procedure CreateDimFilterString(): Text
    var
        Dimension: Record Dimension;
        DimFilterString: Text;
    begin
        //SC<< Added function to create dimension filter string
        if Dimension.Get(GLSetup."Global Dimension 1 Code") then
            if SetDim1Filter <> '' then
                DimFilterString := Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim1Filter);

        if Dimension.Get(GLSetup."Global Dimension 2 Code") then
            if SetDim2Filter <> '' then
                DimFilterString += ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim2Filter);

        if Dimension.Get(c_Dimension3) then
            if SetDim3Filter <> '' then
                DimFilterString += ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim3Filter);

        if DimFilterString <> '' then
            DimFilterString := Dimension.TableCaption + ' Filter: ' + DimFilterString;

        exit(DimFilterString);
        //SC>>
    end;

    local procedure GetTranslatedDecForGLAccount(AccountNo: Code[20]; var Description: Text[100])
    var
        Language: Record Language;
        DocText: Record "PEB Translation Texts-2";
        PEBTxtLangMgt: Codeunit "PEB Text Language Mgt.";
    begin
        if GlobalLanguage() = 1033 then
            exit;

        Language.Reset();
        Language.SetRange("Windows Language ID", GlobalLanguage());
        if Language.FindFirst() then
            Description := CopyStr(PEBTxtLangMgt.TableTranslations(DocText.Type::"G/L Account", Language.Code, AccountNo, CopyStr(Description, 1, 100)), 1, 100);
    end;
    //SC<<
    local procedure GetSourceName(pGLEntry: Record "G/L Entry"): Text;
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
    //SC>>
}

