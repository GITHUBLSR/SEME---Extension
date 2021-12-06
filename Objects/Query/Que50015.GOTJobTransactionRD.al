Query 50015 "GOT Job Transaction RD"
{
    // 1150-36 HELOHR New Query.

    Caption = 'Job Transaction RD';

    elements
    {
        dataitem(Job_Ledger_Entry; "Job Ledger Entry")
        {
            column(Posting_Date; "Posting Date")
            {
            }
            column(Job_No; "Job No.")
            {
            }
            column(Job_Task_No; "Job Task No.")
            {
            }
            column(Type; Type)
            {
            }
            column(No; "No.")
            {
            }
            column(Unit_of_Measure_Code; "Unit of Measure Code")
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(Sum_Unit_Cost_LCY; "Unit Cost (LCY)")
            {
                Method = Sum;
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
            column(Ledger_Entry_Type; "Ledger Entry Type")
            {
            }
        }
    }
}

