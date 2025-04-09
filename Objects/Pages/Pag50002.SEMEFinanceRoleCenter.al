/// <summary>
/// Page GOT SEME Finance Role Center (ID 50002).
/// EVLSR 240529 #52884 BC24 Compilation
/// </summary>
page 50002 "GOT SEME Finance Role Center"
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
                    ApplicationArea = Basic, Suite;
                }
                part(FinanceActivities; "GOT Finance Activities")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            group("<Finance Activities>")
            {
                part(FinancePerformance; "Finance Performance")
                {
                    ApplicationArea = Basic, Suite;
                }
                part(MyJobQueue; "My Job Queue")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                part(MyVendors; "My Vendors")
                {
                    ApplicationArea = Basic, Suite;
                }
                part(ReportInboxPart; "Report Inbox Part")
                {
                    ApplicationArea = Basic, Suite;
                }
                systempart(MyNotes; MyNotes)
                {
                    ApplicationArea = Basic, Suite;
                }
                //BC26<<
                // part(PowerBIReportSpinnerPart; "Power BI Report Spinner Part")
                // {
                //     ApplicationArea = Basic, Suite;
                // }
                part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
                {
                    ApplicationArea = Basic, Suite;
                }
                //BC26>>
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action(AccountSchedule)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'A&ccount Schedule';
                Image = "Report";
                RunObject = report "Account Schedule";
            }
            action(GLTrialBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&G/L Trial Balance';
                Image = "Report";
                RunObject = report "Trial Balance";
            }
            action(BankDetailTrialBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Bank Detail Trial Balance';
                Image = "Report";
                RunObject = report "Bank Acc. - Detail Trial Bal.";
            }
            action(Budget)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bu&dget';
                Image = "Report";
                RunObject = report Budget;
            }
            action(TrialBalanceBudget)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Bala&nce/Budget';
                Image = "Report";
                RunObject = report "Trial Balance/Budget";
            }
            action(TrialBalancebyPeriod)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Balance by &Period';
                Image = "Report";
                RunObject = report "Trial Balance by Period";
            }
            action(FiscalYearBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Fiscal Year Balance';
                Image = "Report";
                RunObject = report "Fiscal Year Balance";
            }
            action(BalanceCompPrevYear)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance Comp. - Prev. Y&ear';
                Image = "Report";
                RunObject = report "Balance Comp. - Prev. Year";
            }
            action(ClosingTrialBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Closing Trial Balance';
                Image = "Report";
                RunObject = report "Closing Trial Balance";
            }
            action(Balancesheet)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance sheet';
                Image = "Report";
                //#52884<<
                // RunObject = report "Balance sheet";
                RunObject = report "SE Balance sheet";
                //#52884>>
            }
            action(Incomestatement)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Income statement';
                Image = "Report";
                //#52884<<
                // RunObject = report "Income statement";
                RunObject = report "SE Income statement";
                //#52884>>
            }
            action(Action46)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Fiscal Year Balance';
                Image = "Report";
                RunObject = report "Fiscal Year Balance";

            }
            action(Action47)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance C&omp. . Prev. Year';
                Image = "Report";
                RunObject = report "Balance Comp. - Prev. Year";
            }
            separator(Separator49)
            {
            }
            action(AgedAccountsReceivable)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Aged Accounts Receivable';
                Image = "Report";
                RunObject = report "Aged Accounts Receivable";
            }
            action(AgedAccountsPayable)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Aged Accou&nts Payable';
                Image = "Report";
                RunObject = report "Aged Accounts Payable";
            }
            action(ReconcileCustandVendAccs)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Reconcile Cust. and &Vend. Accs';
                Image = "Report";
                RunObject = report "Reconcile Cust. and Vend. Accs";
            }
            separator(Separator53)
            {
            }
            action(VATRegistrationNoCheck)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT Reg&istration No. Check';
                Image = "Report";
                RunObject = report "VAT Registration No. Check";
            }
            action(VATExceptions)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT E&xceptions';
                Image = "Report";
                RunObject = report "VAT Exceptions";
            }
            action(VATStatement)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT State&ment';
                Image = "Report";
                RunObject = report "VAT Statement";
            }
            action(VATVIESDeclarationTaxAuth)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT - VI&ES Declaration Tax Auth';
                Image = "Report";
                RunObject = report "VAT- VIES Declaration Tax Auth";
            }
            action(VATVIESDeclarationDisk)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT - VIES Declaration Dis&k';
                Image = "Report";
                RunObject = report "VAT- VIES Declaration Disk";
            }
            action(ECSalesList)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'EC &Sales List';
                Image = "Report";
                RunObject = report "EC Sales List";
            }
        }
        area(embedding)
        {
            ToolTip = 'Collect and make payments, prepare statements, and manage reminders.';
            action(ChartofAccounts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Chart of Accounts';
                RunObject = page "Chart of Accounts";
            }
            action(BankAccounts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Accounts';
                Image = BankAccount;
                RunObject = page "Bank Account List";
            }
            action(Customers)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customers';
                Image = Customer;
                RunObject = page "Customer List";
            }
            action(CustomersBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance';
                Image = Balance;
                RunObject = page "Customer List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
            }
            action(Vendors)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Vendors';
                Image = Vendor;
                RunObject = page "Vendor List";
            }
            action(VendorsBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance';
                Image = Balance;
                RunObject = page "Vendor List";
                RunPageView = where("Balance (LCY)" = filter(<> 0));
            }
            action(VendorsPaymentonHold)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Payment on Hold';
                RunObject = page "Vendor List";
                RunPageView = where(Blocked = filter(Payment));
            }
            action(VATStatements)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT Statements';
                RunObject = page "VAT Statement Names";
            }
            action(PurchaseInvoices)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Invoices';
                RunObject = page "Purchase Invoices";
            }
            action(SalesInvoices)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Invoices';
                Image = Invoice;
                RunObject = page "Sales Invoice List";
            }
            action(CashReceiptJournals)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cash Receipt Journals';
                Image = Journals;
                RunObject = page "General Journal Batches";
                RunPageView = where("Template Type" = const("Cash Receipts"),
                                    Recurring = const(false));
            }
            action(PaymentJournals)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Payment Journals';
                Image = Journals;
                RunObject = page "General Journal Batches";
                RunPageView = where("Template Type" = const(Payments),
                                    Recurring = const(false));
            }
            action(GeneralJournals)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'General Journals';
                Image = Journal;
                RunObject = page "General Journal Batches";
                RunPageView = where("Template Type" = const(General),
                                    Recurring = const(false));
            }
            action(Budgets)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Budgets';
                RunObject = page "G/L Budget Names";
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
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = page "Posted Sales Invoices";
                }
                action(PostedSalesCreditMemos)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = page "Posted Sales Credit Memos";
                }
                action(PostedPurchaseInvoices)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = page "Posted Purchase Invoices";
                }
                action(PostedPurchaseCreditMemos)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = page "Posted Purchase Credit Memos";
                }
                action(IssuedReminders)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Issued Reminders';
                    Image = OrderReminder;
                    RunObject = page "Issued Reminder List";
                }
                action(IssuedFiChargeMemos)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Issued Fi. Charge Memos';
                    RunObject = page "Issued Fin. Charge Memo List";
                }
                action(GLRegisters)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'G/L Registers';
                    Image = GLRegisters;
                    RunObject = page "G/L Registers";
                }
            }
            group(FixedAssets)
            {
                Caption = 'Fixed Assets';
                Image = FixedAssets;
                action("Fixed Assets")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Fixed Assets';
                    RunObject = page "Fixed Asset List";
                }
                action("Main Asset")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Main Asset';
                    RunObject = page "GOT Main Fixed Asset List";
                }
                action(TenantList)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Tenant List';
                    RunObject = page "GOT FA Rental RE Tenant List";
                }
                action(FixedAssetsGLJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Fixed Assets G/L Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Assets),
                                        Recurring = const(false));
                }
                action(FixedAssetsJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Fixed Assets Journals';
                    RunObject = page "FA Journal Batches";
                    RunPageView = where(Recurring = const(false));
                }
                action(FixedAssetsReclassJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Fixed Assets Reclass. Journals';
                    RunObject = page "FA Reclass. Journal Batches";
                }
                action("<Action3>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Recurring General Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(General),
                                        Recurring = const(true));
                }
                action(RecurringFixedAssetJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Recurring Fixed Asset Journals';
                    RunObject = page "FA Journal Batches";
                    RunPageView = where(Recurring = const(true));
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                Image = Administration;
                action(Currencies)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Currencies';
                    Image = Currency;
                    RunObject = page Currencies;
                }
                action(AccountingPeriods)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = page "Accounting Periods";
                }
                action(NumberSeries)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Number Series';
                    RunObject = page "No. Series";
                }
                action(AnalysisViews)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Analysis Views';
                    RunObject = page "Analysis View List";
                }
                action(AccountSchedules)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Account Schedules';
                    RunObject = page "Account Schedule Names";
                }
                action(Dimensions)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = page Dimensions;
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                }
                action(BankAccountPostingGroups)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bank Account Posting Groups';
                    RunObject = page "Bank Account Posting Groups";
                }
                action(AutomaticAcclist)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Automatic Acc list';
                    //#52884<<
                    // RunObject = page "Automatic Acc. List";
                    RunObject = page "Automatic Account List";
                    //#52884>>
                }
            }
        }
        area(creation)
        {
            action(SalesInvoice)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Invoice';
                Image = NewSalesInvoice;
                //Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = page "Sales Invoice";
                RunPageMode = Create;
            }
            action(SalesCreditMemo)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Credit &Memo';
                Image = CreditMemo;
                //Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = page "Sales Credit Memo";
                RunPageMode = Create;
            }
            action(SalesFinChargeMemo)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Fin. Charge Memo';
                Image = FinChargeMemo;
                //Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = page "Finance Charge Memo";
                RunPageMode = Create;
            }
            action(SalesReminder)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Reminder';
                Image = Reminder;
                // Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = page Reminder;
                RunPageMode = Create;
            }
            separator(Separator554)
            {
            }
            action(PurchaseInvoice)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Purchase Invoice';
                Image = NewPurchaseInvoice;
                //Promoted = false;
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = page "Purchase Invoice";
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
                ApplicationArea = Basic, Suite;
                Caption = 'Cash Re&ceipt Journal';
                Image = CashReceiptJournal;
                RunObject = page "Cash Receipt Journal";
            }
            action(PaymentJournal)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Payment &Journal';
                Image = PaymentJournal;
                RunObject = page "Payment Journal";
            }
            action(PaymentRegistration)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Payment Registration';
                Image = Payment;
                RunObject = page "Payment Registration";
            }
            separator(Separator77)
            {
            }
            action(PaymentReconciliationJournals)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Payment Reconciliation Journals';
                Image = ApplyEntries;
                //Promoted = true;
                //PromotedIsBig = true;
                RunObject = page "Pmt. Reconciliation Journals";
                RunPageMode = View;
            }
            action(BankAccountReconciliations)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'B&ank Account Reconciliations';
                Image = BankAccountRec;
                RunObject = page "Bank Acc. Reconciliation";
            }
            action(AdjustExchangeRates)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Adjust E&xchange Rates';
                Ellipsis = true;
                Image = AdjustExchangeRates;
                RunObject = report "Exch. Rate Adjustment";
            }
            action(CalcandPostVATSettlement)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Calc. and Pos&t VAT Settlement';
                Ellipsis = true;
                Image = SettleOpenTransactions;
                RunObject = report "Calc. and Post VAT Settlement";
            }
            separator(Separator84)
            {
                Caption = 'Administration';
                IsHeader = true;
            }
            action(AccountScheduleNames)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Account Schedule Names';
                Image = Accounts;
                RunObject = page "Account Schedule Names";
            }
            action(Action1100566015)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Account Schedules';
                Image = Account;
                RunObject = page "Account Schedule";
            }
            separator(Separator1100566017)
            {
            }
            action(Action1100566013)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Analysis &Views';
                Image = AnalysisView;
                RunObject = page "Analysis View List";
            }
            action(AnalysisbyDimensions)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Analysis by &Dimensions';
                Image = AnalysisViewDimension;
                RunObject = page "Analysis by Dimensions";
            }
            separator(Separator1100566014)
            {
            }
            action(Navigate)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Navi&gate';
                Image = Navigate;
                RunObject = page Navigate;
            }
        }
    }
}

