// report 76712 "new PEB General Ledger"
// {
//     Caption = ' nEW General Ledger';
//     DefaultLayout = RDLC;
//     RDLCLayout = './Layouts/GeneralLedger.rdl';
//     UsageCategory = None;
//     dataset
//     {
//         dataitem(HeaderInfo; Integer)
//         {
//             DataItemTableView = sorting(Number);
//             MaxIteration = 1;
//             column(Header_ID; 1)
//             {
//             }
//             column(FontSizeBoddy; 7)
//             {
//             }
//             column(FormatAmount; '#,##0.00')
//             {
//             }
//             column(HeaderCaption; ReportCaptionLbl)
//             {
//             }
//             column(DateTimeString; DateTimeString)
//             {

//             }
//             column(COMPANYNAME; CompanyProperty.DisplayName())
//             {
//             }
//             column(PeriodText; BaseReportsGLAcc.GetPeriodFilter())
//             {
//             }
//             column(UserId; BaseReportsGLAcc.GetUserID())
//             {
//             }
//             column(PageNoCaption; BaseReportsGLAcc.GetPageNoCaption())
//             {
//             }
//             column(RecordFilter; BaseReportsGLAcc.GetRecordFilter())
//             {
//             }
//             column(GLEntryRecordFilter; BaseReportsGLEntry.GetRecordFilter())
//             {
//             }
//             column(DimRecordFilter; DimFilterString)
//             {
//             }

//             column(Cap01; GLDateCaptionLbl)
//             {
//             }
//             column(Cap02; GLDocumentNoCaptionLbl)
//             {
//             }
//             column(Cap03; GLDescriptionCaptionLbl)
//             {
//             }
//             column(Cap04; Dim1Cap)
//             {
//             }
//             column(Cap05; Dim2Cap)
//             {
//             }
//             column(Cap06; GLAmountCaptionLbl)
//             {
//             }
//             column(Cap07; GLBalCaptionLbl)
//             {
//             }
//             column(Cap08; GLEntryNoCaptionLbl)
//             {
//             }
//         }
//         dataitem("G/L Account"; "G/L Account")
//         {
//             DataItemTableView = where("Account Type" = const(Posting));
//             RequestFilterFields = "No.", Name;
//             column(GLAccount_ID; 1)
//             {
//             }
//             column(GLAcc_No; "No.")
//             {
//             }
//             column(GLAcc_Name; Name)
//             {
//             }
//             column(StartBalance; StartBalance)
//             {
//                 AutoFormatType = 1;
//             }
//             dataitem("G/L Entry"; "G/L Entry")
//             {
//                 DataItemLink = "G/L Account No." = field("No.");
//                 DataItemLinkReference = "G/L Account";
//                 DataItemTableView = sorting("G/L Account No.", "Posting Date");
//                 RequestFilterFields = "Posting Date";
//                 column(GLEntry_ID; 1)
//                 {
//                 }
//                 column(GLEntry_PostingDate; Format("Posting Date"))
//                 {
//                 }
//                 column(GLEntry_DocumentNo; "Document No.")
//                 {
//                 }
//                 column(GLEntry_Description; Description)
//                 {
//                 }
//                 column(GLEntry_Dim1; "Global Dimension 1 Code")
//                 {
//                 }
//                 column(GLEntry_Dim2; "Global Dimension 2 Code")
//                 {
//                 }
//                 column(GLEntry_Amount; Amount)
//                 {
//                 }
//                 column(GLBalance; GLBalance)
//                 {
//                     AutoFormatType = 1;
//                 }
//                 column(GLEntry_EntryNo; "Entry No.")
//                 {
//                 }
//                 column(SourceName; DimOrSourceName)
//                 {
//                 }
//                 column(ShowSourceName; SetShowSourceName)
//                 {
//                 }
//                 //SC<<
//                 column(c_DimensionValue1; c_DimensionValue1)
//                 {
//                 }
//                 column(c_DimensionValue2; c_DimensionValue2)
//                 {
//                 }
//                 column(c_DimensionValue3; c_DimensionValue3)
//                 {
//                 }
//                 column(VendorName; t_Name)
//                 {
//                 }
//                 //SC>>

//                 trigger OnAfterGetRecord();
//                 var
//                     DimSetEntry: Record "Dimension Set Entry";
//                 begin

//                     GLBalance := GLBalance + Amount;
//                     DimOrSourceName := SetDimOrSourceNameExpression("G/L Entry");

//                     //SC<<
//                     if "Source Type" = "source type"::Vendor then begin
//                         if r_Vendor.Get("Source No.") then
//                             t_Name := r_Vendor.Name
//                         else
//                             t_Name := '';
//                     end;
//                     Clear(c_DimensionValue1);
//                     Clear(c_DimensionValue2);
//                     Clear(c_DimensionValue3);
//                     if c_Dimension1 <> '' then begin
//                         if DimSetEntry.Get("Dimension Set ID", c_Dimension1) then
//                             c_DimensionValue1 := DimSetEntry."Dimension Value Code";
//                     end;
//                     if c_Dimension2 <> '' then begin
//                         if DimSetEntry.Get("Dimension Set ID", c_Dimension2) then
//                             c_DimensionValue2 := DimSetEntry."Dimension Value Code";
//                     end;
//                     if c_Dimension3 <> '' then begin
//                         if DimSetEntry.Get("Dimension Set ID", c_Dimension3) then
//                             c_DimensionValue3 := DimSetEntry."Dimension Value Code";
//                     end;
//                     //SC>>
//                 end;

//                 trigger OnPreDataItem();

//                 begin
//                     GLBalance := StartBalance;
//                     SetDimFilterOnGLEntry(1, "G/L Entry", SetDim1Filter);
//                     SetDimFilterOnGLEntry(2, "G/L Entry", SetDim2Filter);
//                     SetDimFilterOnGLEntry(3, "G/L Entry", SetDim3Filter);
//                     SetDimFilterOnGLEntry(4, "G/L Entry", SetDim4Filter);
//                     SetDimFilterOnGLEntry(5, "G/L Entry", SetDim5Filter);
//                     SetDimFilterOnGLEntry(6, "G/L Entry", SetDim6Filter);
//                     SetDimFilterOnGLEntry(7, "G/L Entry", SetDim7Filter);
//                     SetDimFilterOnGLEntry(8, "G/L Entry", SetDim8Filter);
//                     //SC<<


//                     //SC>>
//                 end;
//             }

//             trigger OnAfterGetRecord();
//             begin
//                 StartBalance := 0;
//                 if GLDateFilter <> '' then begin
//                     GLEntry.Reset();
//                     GLEntry.SetCurrentKey("G/L Account No.", "Business Unit Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
//                     GLEntry.SetRange("G/L Account No.", "No.");
//                     CopyFilter("Business Unit Filter", GLEntry."Business Unit Code");
//                     SetDimFilterOnGLEntry(1, GLEntry, SetDim1Filter);
//                     SetDimFilterOnGLEntry(2, GLEntry, SetDim2Filter);
//                     SetDimFilterOnGLEntry(3, GLEntry, SetDim3Filter);
//                     SetDimFilterOnGLEntry(4, GLEntry, SetDim4Filter);
//                     SetDimFilterOnGLEntry(5, GLEntry, SetDim5Filter);
//                     SetDimFilterOnGLEntry(6, GLEntry, SetDim6Filter);
//                     SetDimFilterOnGLEntry(7, GLEntry, SetDim7Filter);
//                     SetDimFilterOnGLEntry(8, GLEntry, SetDim8Filter);
//                     GLEntry.SetFilter("Posting Date", GLDateFilter);
//                     GLEntry.SetRange("Posting Date", 0D, ClosingDate(GLEntry.GetRangeMin("Posting Date") - 1));
//                     GLEntry.CalcSums(Amount);
//                     StartBalance := GLEntry.Amount;
//                 end;
//                 if StartBalance = 0 then begin
//                     GLEntry.Reset();
//                     GLEntry.SetCurrentKey("G/L Account No.", "Business Unit Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
//                     GLEntry.SetRange("G/L Account No.", "No.");
//                     CopyFilter("Business Unit Filter", GLEntry."Business Unit Code");
//                     SetDimFilterOnGLEntry(1, GLEntry, SetDim1Filter);
//                     SetDimFilterOnGLEntry(2, GLEntry, SetDim2Filter);
//                     SetDimFilterOnGLEntry(3, GLEntry, SetDim3Filter);
//                     SetDimFilterOnGLEntry(4, GLEntry, SetDim4Filter);
//                     SetDimFilterOnGLEntry(5, GLEntry, SetDim5Filter);
//                     SetDimFilterOnGLEntry(6, GLEntry, SetDim6Filter);
//                     SetDimFilterOnGLEntry(7, GLEntry, SetDim7Filter);
//                     SetDimFilterOnGLEntry(8, GLEntry, SetDim8Filter);
//                     GLEntry.SetFilter("Posting Date", GLDateFilter);
//                     if GLEntry.IsEmpty() then
//                         CurrReport.Skip();
//                 end;

//                 GetTranslatedDecForGLAccount("G/L Account"."No.", "G/L Account".Name);
//             end;
//         }
//     }

//     requestpage
//     {
//         SaveValues = true;
//         layout
//         {
//             area(Content)
//             {

//                 group(Options)
//                 {
//                     Caption = 'Options';
//                     field(ShowSourceName; SetShowDimOrSourceName)
//                     {
//                         ApplicationArea = All;
//                         Caption = 'Show';
//                         OptionCaption = 'Dimension 1 and 2,Extended Dimensions,Source Name';
//                         ToolTip = 'Show either the global dimensions, extended dimsensions or source names';
//                     }
//                     group(DimensionFilter)
//                     {
//                         Caption = 'Dimension Filter';

//                         field(Dim1Filter; SetDim1Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,3,1';
//                             ToolTip = 'Specifies by which global dimension data is shown. Global dimensions are the dimensions that you analyze most frequently. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
//                             Visible = DimVisible1;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Global Dimension 1 Code", Text));
//                             end;
//                         }
//                         field(Dim2Filter; SetDim2Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,3,2';
//                             ToolTip = 'Specifies by which global dimension data is shown. Global dimensions are the dimensions that you analyze most frequently. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
//                             Visible = DimVisible2;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Global Dimension 2 Code", Text));
//                             end;
//                         }
//                         field(Dim3Filter; SetDim3Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 3 Code";
//                             ToolTip = 'Specifies by which dimension data is shown.';
//                             Visible = DimVisible3;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 3 Code", Text));
//                             end;
//                         }
//                         field(Dim4Filter; SetDim4Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 4 Code";
//                             ToolTip = 'Specifies by which dimension data is shown.';
//                             Visible = DimVisible4;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 4 Code", Text));
//                             end;
//                         }
//                         field(Dim5Filter; SetDim5Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 5 Code";
//                             ToolTip = 'Specifies by which dimension data is shown.';
//                             Visible = DimVisible5;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 5 Code", Text));
//                             end;
//                         }
//                         field(Dim6Filter; SetDim6Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 6 Code";
//                             ToolTip = 'Specifies by which dimension data is shown.';
//                             Visible = DimVisible6;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 6 Code", Text));
//                             end;
//                         }
//                         field(Dim7Filter; SetDim7Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 7 Code";
//                             ToolTip = 'Specifies by which dimension data is shown.';
//                             Visible = DimVisible7;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 7 Code", Text));
//                             end;
//                         }
//                         field(Dim8Filter; SetDim8Filter)
//                         {
//                             ApplicationArea = Dimensions;
//                             CaptionClass = '1,6,' + GLSetup."Shortcut Dimension 8 Code";
//                             ToolTip = 'Specifies by which dimension data is shown.';
//                             Visible = DimVisible8;

//                             trigger OnLookup(var Text: Text): Boolean
//                             var
//                                 DimensionValue: Record "Dimension Value";
//                             begin
//                                 exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 8 Code", Text));
//                             end;
//                         }
//                         field(c_Dimension1; c_Dimension1)
//                         {
//                             ApplicationArea = Basic, Suite;
//                             Caption = 'Dimension 1';
//                             TableRelation = Dimension;
//                         }
//                         field(c_Dimension2; c_Dimension2)
//                         {
//                             ApplicationArea = Basic, Suite;
//                             Caption = 'Dimension 2';
//                             TableRelation = Dimension;
//                         }
//                         field(c_Dimension3; c_Dimension3)
//                         {
//                             ApplicationArea = Basic, Suite;
//                             Caption = 'Dimension 3';
//                             TableRelation = Dimension;
//                         }
//                     }
//                 }
//             }
//         }
//     }
//     trigger OnInitReport()
//     begin
//         SetDimensionsVisibility();
//     end;

//     trigger OnPreReport();
//     begin
//         if "G/L Entry".GetFilter("Posting Date") <> '' then
//             "G/L Account".SetFilter("Date Filter", "G/L Entry".GetFilter("Posting Date"));
//         "G/L Entry".SetRange("Posting Date");
//         RecRef.GetTable("G/L Account");
//         BaseReportsGLAcc.SetRecFiltersForReport(RecRef);
//         GLDateFilter := CopyStr("G/L Account".GetFilter("Date Filter"), 1, 30);
//         DateTimeString := Format(Today()) + ' ' + Format(Time());

//         "G/L Entry".SetAutoCalcFields("Shortcut Dimension 3 Code", "Shortcut Dimension 4 Code", "Shortcut Dimension 5 Code", "Shortcut Dimension 6 Code", "Shortcut Dimension 7 Code", "Shortcut Dimension 8 Code");
//         DimFilterString := CreateDimFilterString(SetDim1Filter, SetDim2Filter, SetDim3Filter, SetDim4Filter, SetDim5Filter, SetDim6Filter, SetDim7Filter, SetDim8Filter);
//         RecRef.GetTable("G/L Entry");
//         BaseReportsGLEntry.SetRecFiltersForReport(RecRef);

//         case SetShowDimOrSourceName of
//             SetShowDimOrSourceName::"Dimension 1 and 2":
//                 begin
//                     Dim1Cap := CaptionClassTranslate('1,1,1');
//                     Dim2Cap := CaptionClassTranslate('1,1,2');
//                 end;
//             SetShowDimOrSourceName::"Extended Dimensions":
//                 begin
//                     Dim1Cap := ExtendedDimensionsLbl;
//                 end;
//             SetShowDimOrSourceName::SourceName:
//                 begin
//                     Dim1Cap := SourceNameLbl;
//                     Dim2Cap := '';
//                 end;
//         end;
//     end;

//     local procedure SetDimensionsVisibility()
//     var
//         DimMgt: Codeunit DimensionManagement;
//     begin
//         GLSetup.Get();

//         DimVisible1 := false;
//         DimVisible2 := false;
//         DimVisible3 := false;
//         DimVisible4 := false;
//         DimVisible5 := false;
//         DimVisible6 := false;
//         DimVisible7 := false;
//         DimVisible8 := false;

//         DimMgt.UseShortcutDims(
//           DimVisible1, DimVisible2, DimVisible3, DimVisible4, DimVisible5, DimVisible6, DimVisible7, DimVisible8);

//         Clear(DimMgt);
//     end;

//     local procedure SetDimFilterOnGLEntry(DimNo: Integer; var GLEntry: Record "G/L Entry"; DimFilter: Text)
//     begin
//         if DimFilter = '' then
//             exit;

//         case DimNo of
//             1:
//                 GLEntry.SetFilter("Global Dimension 1 Code", DimFilter);
//             2:
//                 GLEntry.SetFilter("Global Dimension 2 Code", DimFilter);
//             3:
//                 GLEntry.SetFilter("Shortcut Dimension 3 Code", DimFilter);
//             4:
//                 GLEntry.SetFilter("Shortcut Dimension 4 Code", DimFilter);
//             5:
//                 GLEntry.SetFilter("Shortcut Dimension 5 Code", DimFilter);
//             6:
//                 GLEntry.SetFilter("Shortcut Dimension 6 Code", DimFilter);
//             7:
//                 GLEntry.SetFilter("Shortcut Dimension 7 Code", DimFilter);
//             8:
//                 GLEntry.SetFilter("Shortcut Dimension 8 Code", DimFilter);
//         end;

//     end;

//     local procedure SetDimOrSourceNameExpression(var GLEntry: Record "G/L Entry") DimOrSourceName: Text;
//     begin
//         DimOrSourceName := '';
//         case SetShowDimOrSourceName of
//             SetShowDimOrSourceName::"Dimension 1 and 2":
//                 SetShowSourceName := false;
//             SetShowDimOrSourceName::"Extended Dimensions":
//                 begin
//                     SetShowSourceName := true;
//                     DimOrSourceName := CreateGLEntryDimString(GLEntry);
//                 end;
//             SetShowDimOrSourceName::SourceName:
//                 begin
//                     SetShowSourceName := true;
//                     DimOrSourceName := GetSourceName("G/L Entry");
//                 end;
//         end;
//         exit(DimOrSourceName);
//     end;

//     local procedure CreateGLEntryDimString(GLEntry: Record "G/L Entry") DimOrSourceName: Text
//     begin
//         DimOrSourceName := '';
//         if GLEntry."Global Dimension 1 Code" <> '' then
//             DimOrSourceName := GLEntry."Global Dimension 1 Code";
//         if GLEntry."Global Dimension 2 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Global Dimension 2 Code";
//         if GLEntry."Shortcut Dimension 3 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 3 Code";
//         if GLEntry."Shortcut Dimension 4 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 4 Code";
//         if GLEntry."Shortcut Dimension 5 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 5 Code";
//         if GLEntry."Shortcut Dimension 6 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 6 Code";
//         if GLEntry."Shortcut Dimension 7 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 7 Code";
//         if GLEntry."Shortcut Dimension 8 Code" <> '' then
//             DimOrSourceName := DimOrSourceName + ',' + GLEntry."Shortcut Dimension 8 Code";
//         DimOrSourceName := DelChr(DimOrSourceName, '<', ',');
//         exit(DimOrSourceName);
//     end;

//     local procedure CreateDimFilterString(SetDim1Filter: Text; SetDim2Filter: Text; SetDim3Filter: Text; SetDim4Filter: Text; SetDim5Filter: Text; SetDim6Filter: Text; SetDim7Filter: Text; SetDim8Filter: Text) DimFilterString: Text;
//     var
//         Dimension: Record Dimension;
//     begin
//         if Dimension.Get(GLSetup."Global Dimension 1 Code") then begin
//             if SetDim1Filter <> '' then
//                 DimFilterString := Dimension.GetMLFilterCaption(GlobalLanguage()) + ':' + UpperCase(SetDim1Filter);
//         end;
//         if Dimension.Get(GLSetup."Global Dimension 2 Code") then begin
//             if SetDim2Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim2Filter);
//         end;
//         if Dimension.Get(GLSetup."Shortcut Dimension 3 Code") then begin
//             if SetDim3Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim3Filter);
//         end;
//         if Dimension.Get(GLSetup."Shortcut Dimension 4 Code") then begin
//             if SetDim4Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim4Filter);
//         end;
//         if Dimension.Get(GLSetup."Shortcut Dimension 5 Code") then begin
//             if SetDim5Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim5Filter);
//         end;
//         if Dimension.Get(GLSetup."Shortcut Dimension 6 Code") then begin
//             if SetDim6Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim6Filter);
//         end;
//         if Dimension.Get(GLSetup."Shortcut Dimension 7 Code") then begin
//             if SetDim7Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim7Filter);
//         end;
//         if Dimension.Get(GLSetup."Shortcut Dimension 8 Code") then begin
//             if SetDim8Filter <> '' then
//                 DimFilterString := DimFilterString + ', ' + Dimension.GetMLFilterCaption(GlobalLanguage()) + ': ' + UpperCase(SetDim8Filter);
//         end;

//         if DimFilterString <> '' then begin
//             DimFilterString := DelChr(DimFilterString, '<', ',');
//             DimFilterString := Dimension.TableCaption + ' ' + FilterCaptionLbl + ': ' + DimFilterString;
//         end;
//     end;

//     var
//         GLEntry: Record "G/L Entry";
//         GLSetup: Record "General Ledger Setup";
//         r_Vendor: Record Vendor;//SC
//         BaseReportsGLAcc: Codeunit "PEB BaseReports";
//         BaseReportsGLEntry: Codeunit "PEB BaseReports";
//         BaseTables: Codeunit "PEB BaseTables";
//         TextLanguageMgt: Codeunit "PEB Text Language Mgt.";
//         RecRef: RecordRef;
//         DimVisible1: Boolean;
//         DimVisible2: Boolean;
//         DimVisible3: Boolean;
//         DimVisible4: Boolean;
//         DimVisible5: Boolean;
//         DimVisible6: Boolean;
//         DimVisible7: Boolean;
//         DimVisible8: Boolean;
//         //SC<<
//         PrintAllHavingBal: Boolean;//SC

//         PrintClosingEntries: Boolean;//SC
//         SetShowSourceName: Boolean;
//         c_Dimension1: Code[20];
//         c_Dimension2: Code[20];
//         c_Dimension3: Code[20];
//         c_DimensionValue1: Code[20];
//         c_DimensionValue2: Code[20];
//         c_DimensionValue3: Code[20];
//         //SC>>
//         GLBalance: Decimal;
//         StartBalance: Decimal;
//         ExtendedDimensionsLbl: Label 'Dimensions';
//         FilterCaptionLbl: Label 'Filter';
//         GLAmountCaptionLbl: Label 'Amount';
//         GLBalCaptionLbl: Label 'Balance';
//         GLDateCaptionLbl: Label 'Date';
//         GLDescriptionCaptionLbl: Label 'Description';
//         GLDocumentNoCaptionLbl: Label 'Document No';
//         GLEntryNoCaptionLbl: Label 'Entry No';
//         ReportCaptionLbl: Label 'General Ledger';
//         SourceNameLbl: Label 'Source Name';
//         SetShowDimOrSourceName: Option "Dimension 1 and 2","Extended Dimensions",SourceName;
//         DateTimeString: Text;
//         Dim1Cap: Text;
//         Dim2Cap: Text;
//         DimFilterString: Text;
//         DimOrSourceName: Text;
//         SetDim1Filter: Text;
//         SetDim2Filter: Text;
//         SetDim3Filter: Text;
//         SetDim4Filter: Text;
//         SetDim5Filter: Text;
//         SetDim6Filter: Text;
//         SetDim7Filter: Text;
//         SetDim8Filter: Text;
//         GLDateFilter: Text[30];
//         t_Name: Text[100];//SC

//     internal procedure GetTranslatedDecForGLAccount(pAccountNo: Code[20]; var pvDescription: Text[100]);
//     var
//         Language: Record Language;
//         DocText: Record "PEB Translation Texts-2";
//         PEBTxtLangMgt: Codeunit "PEB Text Language Mgt.";

//     begin
//         if GlobalLanguage() = GetLocalLanguageWinID() then
//             exit;

//         Language.Reset();
//         Language.SetRange("Windows Language ID", GlobalLanguage());
//         if Language.FindFirst() then
//             pvDescription := CopyStr(PEBTxtLangMgt.TableTranslations(DocText.Type::"G/L Account", Language.Code, pAccountNo, CopyStr(pvDescription, 1, 100)), 1, 100);
//     end;

//     internal procedure GetLocalLanguageWinID(): Integer;
//     var
//         SweBaseSetup: Record "PEB SweBase Setup";
//         BaseReports: Codeunit "PEB BaseReports";
//     begin
//         SweBaseSetup.GetRec();
//         exit(BaseReports.GetLanguageID(SweBaseSetup."Local Language for Documents"));
//     end;

//     internal procedure GetSourceName(pGLEntry: Record "G/L Entry"): Text;
//     var
//         BankAccount: Record "Bank Account";
//         Customer: Record Customer;
//         Employee: Record Employee;
//         FixedAsset: Record "Fixed Asset";
//         Vendor: Record Vendor;
//     begin
//         if not SweBaseFunctionIsActive('PEB0092') then
//             exit;

//         case pGLEntry."Source Type" of
//             pGLEntry."Source Type"::Vendor:
//                 if Vendor.Get(pGLEntry."Source No.") then
//                     exit(Vendor.Name);
//             pGLEntry."Source Type"::Customer:
//                 if Customer.Get(pGLEntry."Source No.") then
//                     exit(Customer.Name);
//             pGLEntry."Source Type"::"Bank Account":
//                 if BankAccount.Get(pGLEntry."Source No.") then
//                     exit(BankAccount.Name);
//             pGLEntry."Source Type"::"Fixed Asset":
//                 if FixedAsset.Get(pGLEntry."Source No.") then
//                     exit(FixedAsset.Description);
//             pGLEntry."Source Type"::Employee:
//                 if Employee.Get(pGLEntry."Source No.") then
//                     exit(Employee.FullName());
//         end;
//         exit('');
//     end;

//     internal procedure SweBaseFunctionIsActive(PEBCode: Code[10]): Boolean;
//     var
//         DeactivateSweBaseFunction: Record "PEB Deactivate SweBase Func.";
//     begin
//         DeactivateSweBaseFunction.Reset();
//         DeactivateSweBaseFunction.SetRange(Code, PEBCode);

//         exit(DeactivateSweBaseFunction.IsEmpty());
//     end;
// }