Report 76718 "GOT G/L Budget Analysis"
{
    // 1150-44 180417 SHTOMA New Report
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/GL Budget Analysis.rdl';

    Caption = 'G/L Budget Analysis';
    ApplicationArea = All;
    UsageCategory = Administration;

    dataset
    {
        dataitem("G/L Budget Entry"; "G/L Budget Entry")
        {
            DataItemTableView = sorting("Budget Name", "G/L Account No.", "Business Unit Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Budget Dimension 1 Code", "Budget Dimension 2 Code", "Budget Dimension 3 Code", "Budget Dimension 4 Code", Date);
            RequestFilterFields = "Budget Name";
            column(ReportForNavId_1100560012; 1100560012)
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
            column(GLBudgetFilter; TableCaption + ': ' + "G/L Budget Entry".GetFilters)
            {
            }
            column(BudgetName; "Budget Name")
            {
            }
            column(BudgetDim1; "Global Dimension 1 Code")
            {
            }
            column(BudgetDim1Caption; FieldCaption("Global Dimension 1 Code"))
            {
            }
            column(ProjecktCode; "Budget Dimension 1 Code")
            {
            }
            column(ProjektCodeCaption; FieldCaption("Budget Dimension 1 Code"))
            {
            }
            column(BudgetDate; Format(Date))
            {
            }
            column(BudgetGLAccNo; "G/L Account No.")
            {
            }
            column(BudgetGLAccName; GLAccount.Name)
            {
            }
            column(BudgetAmt; Amount)
            {
            }
            column(BudgetDim1Name; Dim1ValueBudget.Name)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Clear(GLAccount);
                Clear(Dim1ValueBudget);

                IF GLAccount.Get("G/L Account No.") THEN;
                IF Dim1ValueBudget.Get('AVDELNINGAR', "Global Dimension 1 Code") THEN;
            end;

            trigger OnPreDataItem()
            begin
                IF "G/L Budget Entry".GetFilter("Budget Name") = '' THEN
                    Error(Text001);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        ReportHdrLbl = 'Project Cost/Period';
        Page = 'Page';
        BudgetProjectLbl = 'Budget/Project';
        TotaltprojektkodLbl = 'Totalt projektkod: ';
        TotaltLbl = 'Totalt: ';
        TotalBudgetLbl = 'Totalt Budget:';
        Budget = 'Budget Amount';
    }

    var
        Dim1ValueBudget: Record "Dimension Value";
        GLAccount: Record "G/L Account";
        Text001: label 'Budget Name must be entered.';
}

