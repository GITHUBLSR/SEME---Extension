Report 50093 "GOT Update Rounding"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Rounding.rdl';

    dataset
    {
        dataitem("General Ledger Setup"; "General Ledger Setup")
        {
            column(ReportForNavId_1100566000; 1100566000)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "General Ledger Setup"."Amount Rounding Precision" := 0.01;
                Modify();
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

