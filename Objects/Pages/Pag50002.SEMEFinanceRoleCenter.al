Page 50002 "GOT SEME Finance Role Center"
{
    // DR-1114 190528 New Page Part Finance Activities

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(ExFlowAPActivities; "Ex A/P Activities")
                {
                }
                part(FinanceActivities; "GOT Finance Activities")
                {
                }
            }
            group("<Finance Activities>")
            {
                part(FinancePerformance; "Finance Performance")
                {
                }
                part(MyJobQueue; "My Job Queue")
                {
                    Visible = false;
                }
                part(MyVendors; "My Vendors")
                {
                }
                part(ReportInboxPart; "Report Inbox Part")
                {
                }
                systempart(MyNotes; MyNotes)
                {
                }
                part(PowerBIReportSpinnerPart; "Power BI Report Spinner Part")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action(AccountSchedule)
            {
                ApplicationArea = Basic;
                Caption = 'A&ccount Schedule';
                Image = "Report";
                RunObject = Report "Account Schedule";
            }
            action(GLTrialBalance)
            {
                ApplicationArea = Basic;
                Caption = '&G/L Trial Balance';
                Image = "Report";
                RunObject = Report "Trial Balance";
            }
            action(BankDetailTrialBalance)
            {
                ApplicationArea = Basic;
                Caption = '&Bank Detail Trial Balance';
                Image = "Report";
                RunObject = Report "Bank Acc. - Detail Trial Bal.";
            }
            action(Action1100566027)
            {
                ApplicationArea = Basic;
                Caption = '&Account Schedule';
                Image = "Report";
                RunObject = Report "Account Schedule";
            }
            action(Budget)
            {
                ApplicationArea = Basic;
                Caption = 'Bu&dget';
                Image = "Report";
                RunObject = Report Budget;
            }
            action(TrialBalanceBudget)
            {
                ApplicationArea = Basic;
                Caption = 'Trial Bala&nce/Budget';
                Image = "Report";
                RunObject = Report "Trial Balance/Budget";
            }
            action(TrialBalancebyPeriod)
            {
                ApplicationArea = Basic;
                Caption = 'Trial Balance by &Period';
                Image = "Report";
                RunObject = Report "Trial Balance by Period";
            }
            action(FiscalYearBalance)
            {
                ApplicationArea = Basic;
                Caption = '&Fiscal Year Balance';
                Image = "Report";
                RunObject = Report "Fiscal Year Balance";
            }
            action(BalanceCompPrevYear)
            {
                ApplicationArea = Basic;
                Caption = 'Balance Comp. - Prev. Y&ear';
                Image = "Report";
                RunObject = Report "Balance Comp. - Prev. Year";
            }
            action(ClosingTrialBalance)
            {
                ApplicationArea = Basic;
                Caption = '&Closing Trial Balance';
                Image = "Report";
                RunObject = Report "Closing Trial Balance";
            }
            action(Balancesheet)
            {
                ApplicationArea = Basic;
                Caption = 'Balance sheet';
                Image = "Report";
                RunObject = Report "Balance sheet";
            }
            action(Incomestatement)
            {
                ApplicationArea = Basic;
                Caption = 'Income statement';
                Image = "Report";
                RunObject = Report "Income statement";
            }
            action(Action46)
            {
                ApplicationArea = Basic;
                Caption = '&Fiscal Year Balance';
                Image = "Report";
                RunObject = Report "Fiscal Year Balance";
            }
            action(Action47)
            {
                ApplicationArea = Basic;
                Caption = 'Balance C&omp. . Prev. Year';
                Image = "Report";
                RunObject = Report "Balance Comp. - Prev. Year";
            }
            separator(Separator49)
            {
            }
            action(AgedAccountsReceivable)
            {
                ApplicationArea = Basic;
                Caption = '&Aged Accounts Receivable';
                Image = "Report";
                RunObject = Report "Aged Accounts Receivable";
            }
            action(AgedAccountsPayable)
            {
                ApplicationArea = Basic;
                Caption = 'Aged Accou&nts Payable';
                Image = "Report";
                RunObject = Report "Aged Accounts Payable";
            }
            action(ReconcileCustandVendAccs)
            {
                ApplicationArea = Basic;
                Caption = 'Reconcile Cust. and &Vend. Accs';
                Image = "Report";
                RunObject = Report "Reconcile Cust. and Vend. Accs";
            }
            separator(Separator53)
            {
            }
            action(VATRegistrationNoCheck)
            {
                ApplicationArea = Basic;
                Caption = 'VAT Reg&istration No. Check';
                Image = "Report";
                RunObject = Report "VAT Registration No. Check";
            }
            action(VATExceptions)
            {
                ApplicationArea = Basic;
                Caption = 'VAT E&xceptions';
                Image = "Report";
                RunObject = Report "VAT Exceptions";
            }
            action(VATStatement)
            {
                ApplicationArea = Basic;
                Caption = 'VAT State&ment';
                Image = "Report";
                RunObject = Report "VAT Statement";
            }
            action(VATVIESDeclarationTaxAuth)
            {
                ApplicationArea = Basic;
                Caption = 'VAT - VI&ES Declaration Tax Auth';
                Image = "Report";
                RunObject = Report "VAT- VIES Declaration Tax Auth";
            }
            action(VATVIESDeclarationDisk)
            {
                ApplicationArea = Basic;
                Caption = 'VAT - VIES Declaration Dis&k';
                Image = "Report";
                RunObject = Report "VAT- VIES Declaration Disk";
            }
            action(ECSalesList)
            {
                ApplicationArea = Basic;
                Caption = 'EC &Sales List';
                Image = "Report";
                RunObject = Report "EC Sales List";
            }
        }
        area(embedding)
        {
            ToolTip = 'Collect and make payments, prepare statements, and manage reminders.';
            action(ChartofAccounts)
            {
                ApplicationArea = Basic;
                Caption = 'Chart of Accounts';
                RunObject = Page "Chart of Accounts";
            }
            action(BankAccounts)
            {
                ApplicationArea = Basic;
                Caption = 'Bank Accounts';
                Image = BankAccount;
                RunObject = Page "Bank Account List";
            }
            action(Customers)
            {
                ApplicationArea = Basic;
                Caption = 'Customers';
                Image = Customer;
                RunObject = Page "Customer List";
            }
            action(CustomersBalance)
            {
                ApplicationArea = Basic;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
            }
            action(Vendors)
            {
                ApplicationArea = Basic;
                Caption = 'Vendors';
                Image = Vendor;
                RunObject = Page "Vendor List";
            }
            action(VendorsBalance)
            {
                ApplicationArea = Basic;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Vendor List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
            }
            action(VendorsPaymentonHold)
            {
                ApplicationArea = Basic;
                Caption = 'Payment on Hold';
                RunObject = Page "Vendor List";
                RunPageView = where(Blocked = filter(Payment));
            }
            action(VATStatements)
            {
                ApplicationArea = Basic;
                Caption = 'VAT Statements';
                RunObject = Page "VAT Statement Names";
            }
            action(PurchaseInvoices)
            {
                ApplicationArea = Basic;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action(SalesInvoices)
            {
                ApplicationArea = Basic;
                Caption = 'Sales Invoices';
                Image = Invoice;
                RunObject = Page "Sales Invoice List";
            }
            action(CashReceiptJournals)
            {
                ApplicationArea = Basic;
                Caption = 'Cash Receipt Journals';
                Image = Journals;
                RunObject = Page "General Journal Batches";
                RunPageView = where("Template Type" = const("Cash Receipts"),
                                    Recurring = const(false));
            }
            action(PaymentJournals)
            {
                ApplicationArea = Basic;
                Caption = 'Payment Journals';
                Image = Journals;
                RunObject = Page "General Journal Batches";
                RunPageView = where("Template Type" = const(Payments),
                                    Recurring = const(false));
            }
            action(GeneralJournals)
            {
                ApplicationArea = Basic;
                Caption = 'General Journals';
                Image = Journal;
                RunObject = Page "General Journal Batches";
                RunPageView = where("Template Type" = const(General),
                                    Recurring = const(false));
            }
            action(Budgets)
            {
                ApplicationArea = Basic;
                Caption = 'Budgets';
                RunObject = Page "G/L Budget Names";
            }
        }
        area(sections)
        {
            group(PostedDocuments)
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                ToolTip = 'View posted invoices and credit memos, and analyze G/L registers.';
                action(PostedSalesInvoices)
                {
                    ApplicationArea = Basic;
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                }
                action(PostedSalesCreditMemos)
                {
                    ApplicationArea = Basic;
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action(PostedPurchaseInvoices)
                {
                    ApplicationArea = Basic;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action(PostedPurchaseCreditMemos)
                {
                    ApplicationArea = Basic;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
                action(IssuedReminders)
                {
                    ApplicationArea = Basic;
                    Caption = 'Issued Reminders';
                    Image = OrderReminder;
                    RunObject = Page "Issued Reminder List";
                }
                action(IssuedFiChargeMemos)
                {
                    ApplicationArea = Basic;
                    Caption = 'Issued Fi. Charge Memos';
                    RunObject = Page "Issued Fin. Charge Memo List";
                }
                action(GLRegisters)
                {
                    ApplicationArea = Basic;
                    Caption = 'G/L Registers';
                    Image = GLRegisters;
                    RunObject = Page "G/L Registers";
                }
            }
            group(FixedAssets)
            {
                Caption = 'Fixed Assets';
                Image = FixedAssets;
                action("Fixed Assets")
                {
                    ApplicationArea = Basic;
                    Caption = 'Fixed Assets';
                    RunObject = Page "Fixed Asset List";
                }
                action("Main Asset")
                {
                    ApplicationArea = Basic;
                    Caption = 'Main Asset';
                    RunObject = Page "GOT Main Fixed Asset List";
                }
                action(TenantList)
                {
                    ApplicationArea = Basic;
                    Caption = 'Tenant List';
                    RunObject = Page "GOT FA Rental RE Tenant List";
                }
                action(FixedAssetsGLJournals)
                {
                    ApplicationArea = Basic;
                    Caption = 'Fixed Assets G/L Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Assets),
                                        Recurring = const(false));
                }
                action(FixedAssetsJournals)
                {
                    ApplicationArea = Basic;
                    Caption = 'Fixed Assets Journals';
                    RunObject = Page "FA Journal Batches";
                    RunPageView = where(Recurring = const(false));
                }
                action(FixedAssetsReclassJournals)
                {
                    ApplicationArea = Basic;
                    Caption = 'Fixed Assets Reclass. Journals';
                    RunObject = Page "FA Reclass. Journal Batches";
                }
                action("<Action3>")
                {
                    ApplicationArea = Basic;
                    Caption = 'Recurring General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type" = const(General),
                                        Recurring = const(true));
                }
                action(RecurringFixedAssetJournals)
                {
                    ApplicationArea = Basic;
                    Caption = 'Recurring Fixed Asset Journals';
                    RunObject = Page "FA Journal Batches";
                    RunPageView = where(Recurring = const(true));
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                Image = Administration;
                action(Currencies)
                {
                    ApplicationArea = Basic;
                    Caption = 'Currencies';
                    Image = Currency;
                    RunObject = Page Currencies;
                }
                action(AccountingPeriods)
                {
                    ApplicationArea = Basic;
                    Caption = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = Page "Accounting Periods";
                }
                action(NumberSeries)
                {
                    ApplicationArea = Basic;
                    Caption = 'Number Series';
                    RunObject = Page "No. Series";
                }
                action(AnalysisViews)
                {
                    ApplicationArea = Basic;
                    Caption = 'Analysis Views';
                    RunObject = Page "Analysis View List";
                }
                action(AccountSchedules)
                {
                    ApplicationArea = Basic;
                    Caption = 'Account Schedules';
                    RunObject = Page "Account Schedule Names";
                }
                action(Dimensions)
                {
                    ApplicationArea = Basic;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page Dimensions;
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                }
                action(BankAccountPostingGroups)
                {
                    ApplicationArea = Basic;
                    Caption = 'Bank Account Posting Groups';
                    RunObject = Page "Bank Account Posting Groups";
                }
                action(AutomaticAcclist)
                {
                    ApplicationArea = Basic;
                    Caption = 'Automatic Acc list';
                    RunObject = Page "Automatic Acc. List";
                }
            }
        }
        area(creation)
        {
            action(SalesInvoice)
            {
                ApplicationArea = Basic;
                Caption = 'Sales &Invoice';
                Image = NewSalesInvoice;
                Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Invoice";
                RunPageMode = Create;
            }
            action(SalesCreditMemo)
            {
                ApplicationArea = Basic;
                Caption = 'Sales Credit &Memo';
                Image = CreditMemo;
                Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Credit Memo";
                RunPageMode = Create;
            }
            action(SalesFinChargeMemo)
            {
                ApplicationArea = Basic;
                Caption = 'Sales &Fin. Charge Memo';
                Image = FinChargeMemo;
                Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Finance Charge Memo";
                RunPageMode = Create;
            }
            action(SalesReminder)
            {
                ApplicationArea = Basic;
                Caption = 'Sales &Reminder';
                Image = Reminder;
                Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page Reminder;
                RunPageMode = Create;
            }
            separator(Separator554)
            {
            }
            action(PurchaseInvoice)
            {
                ApplicationArea = Basic;
                Caption = '&Purchase Invoice';
                Image = NewPurchaseInvoice;
                Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Purchase Invoice";
                RunPageMode = Create;
            }
        }
        area(processing)
        {
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action(CashReceiptJournal)
            {
                ApplicationArea = Basic;
                Caption = 'Cash Re&ceipt Journal';
                Image = CashReceiptJournal;
                RunObject = Page "Cash Receipt Journal";
            }
            action(PaymentJournal)
            {
                ApplicationArea = Basic;
                Caption = 'Payment &Journal';
                Image = PaymentJournal;
                RunObject = Page "Payment Journal";
            }
            action(PaymentRegistration)
            {
                ApplicationArea = Basic;
                Caption = 'Payment Registration';
                Image = Payment;
                RunObject = Page "Payment Registration";
            }
            separator(Separator77)
            {
            }
            action(PaymentReconciliationJournals)
            {
                ApplicationArea = Basic;
                Caption = 'Payment Reconciliation Journals';
                Image = ApplyEntries;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "Pmt. Reconciliation Journals";
                RunPageMode = View;
            }
            action(BankAccountReconciliations)
            {
                ApplicationArea = Basic;
                Caption = 'B&ank Account Reconciliations';
                Image = BankAccountRec;
                RunObject = Page "Bank Acc. Reconciliation";
            }
            action(AdjustExchangeRates)
            {
                ApplicationArea = Basic;
                Caption = 'Adjust E&xchange Rates';
                Ellipsis = true;
                Image = AdjustExchangeRates;
                RunObject = Report "Adjust Exchange Rates";
            }
            action(CalcandPostVATSettlement)
            {
                ApplicationArea = Basic;
                Caption = 'Calc. and Pos&t VAT Settlement';
                Ellipsis = true;
                Image = SettleOpenTransactions;
                RunObject = Report "Calc. and Post VAT Settlement";
            }
            separator(Separator84)
            {
                Caption = 'Administration';
                IsHeader = true;
            }
            action(AccountScheduleNames)
            {
                ApplicationArea = Basic;
                Caption = 'Account Schedule Names';
                Image = Accounts;
                RunObject = Page "Account Schedule Names";
            }
            action(Action1100566015)
            {
                ApplicationArea = Basic;
                Caption = 'Account Schedules';
                Image = Account;
                RunObject = Page "Account Schedule";
            }
            separator(Separator1100566017)
            {
            }
            action(Action1100566013)
            {
                ApplicationArea = Basic;
                Caption = 'Analysis &Views';
                Image = AnalysisView;
                RunObject = Page "Analysis View List";
            }
            action(AnalysisbyDimensions)
            {
                ApplicationArea = Basic;
                Caption = 'Analysis by &Dimensions';
                Image = AnalysisViewDimension;
                RunObject = Page "Analysis by Dimensions";
            }
            separator(Separator1100566014)
            {
            }
            action(Navigate)
            {
                ApplicationArea = Basic;
                Caption = 'Navi&gate';
                Image = Navigate;
                RunObject = Page Navigate;
            }
        }
    }
}

