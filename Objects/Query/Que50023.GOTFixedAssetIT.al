Query 50023 "GOT Fixed Asset IT"
{
    // DR-1131 HELOHR New Quary, FA Class Code=FILTER(IT) on Fixed Asset.

    Caption = 'Fixed Asset IT';

    elements
    {
        dataitem(Fixed_Asset; "Fixed Asset")
        {
            DataItemTableFilter = "FA Class Code" = filter('IT');
            column(No; "No.")
            {
            }
            column(Description; Description)
            {
            }
            column(Description_2; "Description 2")
            {
            }
            column(Serial_No; "Serial No.")
            {
            }
            column(Vendor_No; "Vendor No.")
            {
            }
            column(Inactive; Inactive)
            {
            }
            dataitem(FA_Depreciation_Book; "FA Depreciation Book")
            {
                DataItemLink = "FA No." = Fixed_Asset."No.";
                column(Acquisition_Date; "Acquisition Date")
                {
                }
                column(Disposal_Date; "Disposal Date")
                {
                }
                column(No_of_Depreciation_Years; "No. of Depreciation Years")
                {
                }
                column(No_of_Depreciation_Months; "No. of Depreciation Months")
                {
                }
                column(Depreciation_Ending_Date; "Depreciation Ending Date")
                {
                }
                column(Acquisition_Cost; "Acquisition Cost")
                {
                }
                column(Book_Value; "Book Value")
                {
                }
            }
        }
    }
}

