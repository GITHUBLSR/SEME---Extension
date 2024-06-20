query 50024 "GOT Comment Line FA IT"
{
    // DR-1131 HELOHR New Query to use with Query 50023, filter on tbl "Fixed Asset".

    Caption = 'Comment Line FA IT';

    elements
    {
        dataitem(Comment_Line; "Comment Line")
        {
            DataItemTableFilter = "Table Name" = const("Fixed Asset");
            column(No; "No.")
            {
            }
            column(Line_No; "Line No.")
            {
            }
            column(Date; Date)
            {
            }
            column("Code"; "Code")
            {
            }
            column(Comment; Comment)
            {
            }
        }
    }
}

