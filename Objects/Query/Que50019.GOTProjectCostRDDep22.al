Query 50019 "GOT Project Cost RD Dep 22"
{
    Caption = 'Project Cost RD Dep 22';

    elements
    {
        dataitem(G_L_Entry; "G/L Entry")
        {
            SqlJoinType = CrossJoin;
            DataItemTableFilter = "Global Dimension 1 Code" = filter('22');
            filter(EntryNo; "Entry No.")
            {
            }
            column(Document_Type; "Document Type")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Source_No; "Source No.")
            {
            }
            column(GLAccNo; "G/L Account No.")
            {
            }
            column(Year_Posting_Date; "Posting Date")
            {
                Method = Year;
            }
            column(Month_Posting_Date; "Posting Date")
            {
                Method = Month;
            }
            column(Amount; Amount)
            {
                Method = Sum;
            }
            dataitem(DimSet3; "Dimension Set Entry")
            {
                DataItemLink = "Dimension Set ID" = G_L_Entry."Dimension Set ID";
                SqlJoinType = InnerJoin;
                DataItemTableFilter = "Dimension Code" = filter('PROJEKT');
                column(DimVal3; "Dimension Value Code")
                {
                    Caption = 'Project';
                }
                dataitem(G_L_Account; "G/L Account")
                {
                    DataItemLink = "No." = G_L_Entry."G/L Account No.";
                    column(Account_Name; Name)
                    {
                        Caption = 'Account Name';
                    }
                    dataitem(Job; Job)
                    {
                        DataItemLink = "No." = DimSet3."Dimension Value Code";
                        column(Job_Description; Description)
                        {
                            Caption = 'Project Description';
                        }
                    }
                }
            }
        }
    }
}

