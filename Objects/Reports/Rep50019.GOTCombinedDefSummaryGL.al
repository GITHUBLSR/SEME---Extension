report 50019 "GOT Combined Def. Summary G/L"
{
    // EVNR 180619 New Report
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Combined Def. Summary by GL.rdl';

    Caption = 'Combined Def. Summary by G/L';
    ApplicationArea = All;
    UsageCategory = Administration;

    dataset
    {
        dataitem("Posted Deferral Header"; "Posted Deferral Header")
        {
            RequestFilterFields = "Deferral Doc. Type", CustVendorNo, "Account No.", "Document No.";
            column(ReportForNavId_17; 17)
            {
            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(GLAccTableCaption; TableCaption + ': ' + GLFilter)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(EmptyString; '')
            {
            }
            column(CommonFilter; CommonFilter)
            {
            }
            column(CustNo; CustVendorNo)
            {
            }
            column(No_GLAcc; "Account No.")
            {
            }
            column(DeferralNo; WorkingDeferralNo)
            {
            }
            column(DeferralName; DeferralName)
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Document_Type; "Document Type")
            {
            }
            column(DocumentTypeString; DocumentTypeString)
            {
            }
            column(Line_No; "Line No.")
            {
            }
            column(DeferralDocType; "Deferral Doc. Type")
            {
            }
            column(DeferralDocTypeNo; Format("Deferral Doc. Type", 0, 2))
            {
            }
            column(DeferralSummarySalesCaption; DeferralSummarySalesCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(BalanceCaption; BalanceCaptionLbl)
            {
            }
            column(PeriodCaption; PeriodCaptionLbl)
            {
            }
            column(GLBalCaption; GLBalCaptionLbl)
            {
            }
            column(RemAmtDefCaption; RemAmtDefCaptionLbl)
            {
            }
            column(TotAmtDefCaption; TotAmtDefCaptionLbl)
            {
            }
            column(BalanceAsOfDateCaption; BalanceAsOfDateCaptionLbl + Format(BalanceAsOfDateFilter))
            {
            }
            column(BalanceAsOfDateFilter; BalanceAsOfDateFilter)
            {
            }
            column(DocumentCaption; DocumentCaptionLbl + Format(DocumentFilter))
            {
            }
            column(DocumentFilter; DocumentFilter)
            {
            }
            column(CustomerCaption; CustomerCaptionLbl + Format(CustomerFilter))
            {
            }
            column(AccountNoCaption; AccountNoLbl)
            {
            }
            column(AmtRecognizedCaption; AmtRecognizedLbl)
            {
            }
            column(AccountName; AccountName)
            {
            }
            column(CustName; CustName)
            {
            }
            column(TotalAmtDeferred; "Amount to Defer (LCY)")
            {
            }
            column(NumOfPeriods; "No. of Periods")
            {
            }
            column(DocumentType; "Document Type")
            {
            }
            column(DeferralStartDate; Format("Start Date"))
            {
            }
            column(AmtRecognized; AmtRecognized)
            {
            }
            column(RemainingAmtDeferred; RemainingAmtDeferred)
            {
            }
            column(PostingDate; Format(PostingDate))
            {
            }
            column(DeferralAccount; DeferralAccount)
            {
            }
            column(Amount; "Amount to Defer (LCY)")
            {
            }
            column(LineDescription; LineDescription)
            {
            }
            column(LineType; LineType)
            {
            }
            column(GLDocType; GLDocType)
            {
            }
            column(GenJnlDocNo; "Gen. Jnl. Document No.")
            {
            }

            trigger OnAfterGetRecord()
            var
                GLEntry: Record "G/L Entry";
                PostedDeferralLine: Record "Posted Deferral Line";
                ReverseAmounts: Boolean;
                DeferralDocumentType: Enum "Deferral Document Type";
            begin
                PreviousDeferral := WorkingDeferralNo;
                ReverseAmounts := false;

                LineDescription := '';

                // case "Deferral Doc. Type" of
                //     DeferralDocumentType::"G/L":
                //         IF Vendor.Get(CustVendorNo) THEN begin
                //             DeferralName := Vendor.Name;
                //             WorkingDeferralNo := CustVendorNo;
                //             DocumentTypePurchase(ReverseAmounts);
                //         end;
                //     DeferralDocumentType::Purchase:
                //         IF Customer.Get(CustVendorNo) THEN begin
                //             DeferralName := Customer.Name;
                //             WorkingDeferralNo := CustVendorNo;
                //             DocumentTypeSales(ReverseAmounts);
                //         end;
                //     DeferralDocumentType::Sales:
                //         IF GLAccount.Get("Account No.") THEN begin
                //             DeferralName := GLAccount.Name;
                //             WorkingDeferralNo := GLAccount."No.";
                //             Clear(LineType);
                //             IF GLEntry.Get("Entry No.") THEN begin
                //                 GLDocType := GLEntry."Document Type";
                //                 PostingDate := GLEntry."Posting Date";
                //             end;
                //         end;
                // end;
                case "Deferral Doc. Type" of
                    DeferralDocumentType::Purchase:
                        if Vendor.Get(CustVendorNo) then begin
                            DeferralName := Vendor.Name;
                            WorkingDeferralNo := CustVendorNo;
                            DocumentTypePurchase(ReverseAmounts);
                        end;
                    DeferralDocumentType::Sales:
                        if Customer.Get(CustVendorNo) then begin
                            DeferralName := Customer.Name;
                            WorkingDeferralNo := CustVendorNo;
                            DocumentTypeSales(ReverseAmounts);
                        end;
                    DeferralDocumentType::"G/L":
                        if GLAccount.Get("Account No.") then begin
                            DeferralName := GLAccount.Name;
                            WorkingDeferralNo := GLAccount."No.";
                            Clear(LineType);
                            if GLEntry.Get("Entry No.") then begin
                                GLDocType := GLEntry."Document Type";
                                PostingDate := GLEntry."Posting Date";
                            end;
                        end;
                end;

                if PrintOnlyOnePerPage then begin
                    if (PreviousDeferral <> WorkingDeferralNo) or ((PreviousDeferral = WorkingDeferralNo) and (PrevDefType <> "Deferral Doc. Type")) then
                        UpdatePageGroup();
                end;

                AmtRecognized := 0;
                RemainingAmtDeferred := 0;

                PostedDeferralLine.SetRange("Deferral Doc. Type", "Deferral Doc. Type");
                PostedDeferralLine.SetRange("Gen. Jnl. Document No.", "Gen. Jnl. Document No.");
                PostedDeferralLine.SetRange("Account No.", "Account No.");
                PostedDeferralLine.SetRange("Document Type", "Document Type");
                PostedDeferralLine.SetRange("Document No.", "Document No.");
                PostedDeferralLine.SetRange("Line No.", "Line No.");
                if PostedDeferralLine.Find('-') then
                    repeat
                        DeferralAccount := PostedDeferralLine."Deferral Account";
                        if PostedDeferralLine."Posting Date" <= BalanceAsOfDateFilter then
                            AmtRecognized := AmtRecognized + PostedDeferralLine."Amount (LCY)"
                        else
                            RemainingAmtDeferred := RemainingAmtDeferred + PostedDeferralLine."Amount (LCY)";
                    until (PostedDeferralLine.Next() = 0);

                DocumentTypeString := ReturnSalesDocTypeString("Document Type");
                if ReverseAmounts then begin
                    AmtRecognized := -AmtRecognized;
                    RemainingAmtDeferred := -RemainingAmtDeferred;
                    "Amount to Defer (LCY)" := -"Amount to Defer (LCY)";
                end;

                PrevDefType := "Deferral Doc. Type";

                if RemainingAmtDeferred = 0 then
                    CurrReport.Skip();
                //DR-990 >>
                if PostingDate > BalanceAsOfDateFilter then
                    CurrReport.Skip();
                //DR-990 <<
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 1;
                SetCurrentKey("Deferral Doc. Type", CustVendorNo, "Posting Date", "Gen. Jnl. Document No.", "Account No.", "Document Type", "Document No.", "Line No.");
                // CurrReport.NewPagePerRecord := PrintOnlyOnePerPage;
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
                    Caption = 'Options';
                    field(NewPageperCustomer; PrintOnlyOnePerPage)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'New Page per Customer';
                    }
                    field(BalanceAsOfDateFilter; BalanceAsOfDateFilter)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Balance as of:';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if BalanceAsOfDateFilter = 0D then
                BalanceAsOfDateFilter := WorkDate();
        end;
    }

    labels
    {
        PostingDateCaption = 'Posting Date';
        DocNoCaption = 'Document No.';
        DescCaption = 'Description';
        EntryNoCaption = 'Entry No.';
        NoOfPeriodsCaption = 'No. of Periods';
        DeferralAccountCaption = 'Deferral Account';
        DocTypeCaption = 'Document Type';
        DefStartDateCaption = 'Deferral Start Date';
        AcctNameCaption = 'Account Name';
        LineNoCaption = 'Line No.';
        DeferralNoCaption = 'Account No.';
        DeferralNameCaption = 'Account Name';
        LineDescCaption = 'Line Description';
        LineTypeCaption = 'Line Type';
        Total = 'Total';
        GrandTotal = 'Grand Total';
    }

    trigger OnPreReport()
    begin
        CommonFilter := (Customer.GetFilters + ' ' + Vendor.GetFilters + ' ' + "Posted Deferral Header".GetFilters);
    end;

    var
        Customer: Record Customer;
        GLAccount: Record "G/L Account";
        PostedDeferralHeaderPage: Record "Posted Deferral Header";
        Vendor: Record Vendor;
        PrintOnlyOnePerPage: Boolean;
        DeferralAccount: Code[20];

        PreviousDeferral: Code[20];

        WorkingDeferralNo: Code[20];
        BalanceAsOfDateFilter: Date;
        PostingDate: Date;
        AmtRecognized: Decimal;
        RemainingAmtDeferred: Decimal;
        PageGroupNo: Integer;
        PrevDefType: Enum "Deferral Document Type";
        AccountNoLbl: Label 'Account No.';
        AmtRecognizedLbl: Label 'Amt. Recognized';
        GLBalCaptionLbl: Label 'Balance';
        BalanceAsOfDateCaptionLbl: Label 'Balance as of: ';
        BlanketOrderLbl: Label 'Blanket Order';
        CreditMemoLbl: Label 'Credit Memo';
        CustomerCaptionLbl: Label 'Customer:';
        DeferralSummarySalesCaptionLbl: Label 'Deferral Summary';
        DocumentCaptionLbl: Label 'Document:';
        InvoiceLbl: Label 'Invoice';
        OrderLbl: Label 'Order';
        PageCaptionLbl: Label 'Page';
        PostedCreditMemoLbl: Label 'Posted Credit Memo';
        PostedInvoiceLbl: Label 'Posted Invoice';
        PostedReturnReceiptLbl: Label 'Posted Return Receipt';
        QuoteLbl: Label 'Quote';
        RemAmtDefCaptionLbl: Label 'Remaining Amt. Deferred';
        ReturnOrderLbl: Label 'Return Order';
        ShipmentLbl: Label 'Shipment';
        BalanceCaptionLbl: Label 'This also includes general ledger accounts that only have a balance.';
        PeriodCaptionLbl: Label 'This report also includes closing entries within the period.';
        TotAmtDefCaptionLbl: Label 'Total Amt. Deferred';
        LineType: Enum "Sales Line Type";
        GLDocType: Enum "Gen. Journal Document Type";
        CommonFilter: Text;
        CustomerFilter: Text;
        DocumentFilter: Text;
        DocumentTypeString: Text;
        GLFilter: Text;
        AccountName: Text[50];
        CustName: Text[50];
        DeferralName: Text[100];
        LineDescription: Text[100];

    procedure InitializeRequest(NewPrintOnlyOnePerPage: Boolean; NewBalanceAsOfDateFilter: Date; NewDocumentNoFilter: Text; NewCustomerNoFilter: Text)
    begin
        PrintOnlyOnePerPage := NewPrintOnlyOnePerPage;
        BalanceAsOfDateFilter := NewBalanceAsOfDateFilter;
        CustomerFilter := NewCustomerNoFilter;
        DocumentFilter := NewDocumentNoFilter;
    end;

    local procedure ReturnSalesDocTypeString(SalesDocType: Integer): Text
    begin
        case SalesDocType of
            0:
                exit(QuoteLbl);
            1:
                exit(OrderLbl);
            2:
                exit(InvoiceLbl);
            3:
                exit(CreditMemoLbl);
            4:
                exit(BlanketOrderLbl);
            5:
                exit(ReturnOrderLbl);
            6:
                exit(ShipmentLbl);
            7:
                exit(PostedInvoiceLbl);
            8:
                exit(PostedCreditMemoLbl);
            9:
                exit(PostedReturnReceiptLbl);
            else
                exit('');
        end;
    end;

    local procedure DocumentTypeSales(var ReverseAmounts: Boolean)
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesLine: Record "Sales Line";
    begin
        case "Posted Deferral Header"."Document Type" of
            7: // Posted Invoice
                if SalesInvoiceLine.Get("Posted Deferral Header"."Document No.", "Posted Deferral Header"."Line No.") then begin
                    LineDescription := SalesInvoiceLine.Description;
                    LineType := SalesInvoiceLine.Type;
                    if SalesInvoiceHeader.Get("Posted Deferral Header"."Document No.") then
                        PostingDate := SalesInvoiceHeader."Posting Date";
                end;
            8: // Posted Credit Memo
                if SalesCrMemoLine.Get("Posted Deferral Header"."Document No.", "Posted Deferral Header"."Line No.") then begin
                    LineDescription := SalesCrMemoLine.Description;
                    LineType := SalesCrMemoLine.Type;
                    if SalesCrMemoHeader.Get("Posted Deferral Header"."Document No.") then
                        PostingDate := SalesCrMemoHeader."Posting Date";
                    ReverseAmounts := true;
                end;
            9: // Posted Return Receipt
                if SalesLine.Get("Posted Deferral Header"."Document Type", "Posted Deferral Header"."Document No.", "Posted Deferral Header"."Line No.") then begin
                    LineDescription := SalesLine.Description;
                    LineType := SalesLine.Type;
                    if SalesHeader.Get("Posted Deferral Header"."Document Type", "Posted Deferral Header"."Document No.") then
                        PostingDate := SalesHeader."Posting Date";
                    ReverseAmounts := true;
                end;
        end;
    end;

    local procedure DocumentTypePurchase(var ReverseAmounts: Boolean)
    var
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchInvLine: Record "Purch. Inv. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        case "Posted Deferral Header"."Document Type" of
            7: // Posted Invoice
                if PurchInvLine.Get("Posted Deferral Header"."Document No.", "Posted Deferral Header"."Line No.") then begin
                    LineDescription := PurchInvLine.Description;
                    LineType := PurchInvLine.Type;
                    if PurchInvHeader.Get("Posted Deferral Header"."Document No.") then
                        PostingDate := PurchInvHeader."Posting Date";
                end;
            8: // Posted Credit Memo
                if PurchCrMemoLine.Get("Posted Deferral Header"."Document No.", "Posted Deferral Header"."Line No.") then begin
                    LineDescription := PurchCrMemoLine.Description;
                    LineType := PurchCrMemoLine.Type;
                    if PurchCrMemoHdr.Get("Posted Deferral Header"."Document No.") then
                        PostingDate := PurchCrMemoHdr."Posting Date";
                    ReverseAmounts := true;
                end;
            9: // Posted Return Receipt
                if PurchaseLine.Get("Posted Deferral Header"."Document Type", "Posted Deferral Header"."Document No.", "Posted Deferral Header"."Line No.") then begin
                    LineDescription := PurchaseLine.Description;
                    LineType := PurchaseLine.Type;
                    if PurchaseHeader.Get("Posted Deferral Header"."Document Type", "Posted Deferral Header"."Document No.") then
                        PostingDate := PurchaseHeader."Posting Date";
                    ReverseAmounts := true;
                end;
        end;
    end;

    local procedure UpdatePageGroup()
    begin
        PostedDeferralHeaderPage.Reset();
        if "Posted Deferral Header"."Deferral Doc. Type" = "Posted Deferral Header"."deferral doc. type"::"G/L" then
            PostedDeferralHeaderPage.SetRange("Account No.", "Posted Deferral Header"."Account No.")
        else
            PostedDeferralHeaderPage.SetRange(CustVendorNo, "Posted Deferral Header".CustVendorNo);
        if PostedDeferralHeaderPage.FindFirst() then
            PageGroupNo := PageGroupNo + 1;
    end;
}

