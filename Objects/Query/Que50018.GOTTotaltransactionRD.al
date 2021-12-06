Query 50018 "GOT Total transaction RD"
{
    // 1150-36 HELOHR New Query.

    Caption = 'Total transaction RD';

    elements
    {
        dataitem(Job_Ledger_Entry; "Job Ledger Entry")
        {
            column(Type; Type)
            {
            }
            column(No; "No.")
            {
            }
            column(Posting_Date; "Posting Date")
            {
            }
            column(Job_Task_No; "Job Task No.")
            {
            }
            column(Unit_of_Measure_Code; "Unit of Measure Code")
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(Unit_Cost_LCY; "Unit Cost (LCY)")
            {
            }
            column(Total_Cost_LCY; "Total Cost (LCY)")
            {
            }
            column(Unit_Price_LCY; "Unit Price (LCY)")
            {
            }
            column(Line_Amount_LCY; "Line Amount (LCY)")
            {
            }
            dataitem(Job; Job)
            {
                DataItemLink = "No." = Job_Ledger_Entry."Job No.";
                column(Description; Description)
                {
                }
                column(Bill_to_Customer_No; "Bill-to Customer No.")
                {
                }
                column(Job_Type; "GOT Job Type")
                {
                }
                dataitem(Customer; Customer)
                {
                    DataItemLink = "No." = Job."Bill-to Customer No.";
                    column(Name; Name)
                    {
                    }
                }
            }
        }
    }
}

