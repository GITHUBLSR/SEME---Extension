Report 90002 "GOT UpdateBankGiroType Utrikes"
{
    // HELOHR Update "Giro Type Code", Koncern.
    Caption = 'Update Bank Giro Type Utrikes';
    ProcessingOnly = true;
    UsageCategory = Administration;
    ApplicationArea = All;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            DataItemTableView = sorting("No.") where("Preferred Bank Account Code" = filter('UTRIKES'));
            RequestFilterFields = "No.";
            column(ReportForNavId_1100560000; 1100560000)
            {
            }

            trigger OnAfterGetRecord()
            begin
                i := i + 1;
                NewProgress := ROUND(i / NoOfRec * 10000, 1);
                if (Progress = 0) or (NewProgress >= Progress + 100) then begin
                    ProgressBox.Update(2, NewProgress);
                    Progress := NewProgress;
                end;

                Clear(VendorBankAccount);
                VendorBankAccount.SetCurrentkey("Vendor No.", Code);
                VendorBankAccount.SetRange("Vendor No.", "No.");
                VendorBankAccount.SetRange(Code, 'UTRIKES');
                if VendorBankAccount.FindFirst() then begin
                    VendorBankAccount2 := VendorBankAccount;
                    VendorBankAccount2.Code := 'ISO20022';
                    VendorBankAccount2."PEB Giro Type Code" := 'ISO20022';
                    VendorBankAccount2.Name := Vendor.Name;
                    VendorBankAccount.Delete();
                    VendorBankAccount2.Insert();
                    Vendor."Preferred Bank Account Code" := 'ISO20022';
                    Vendor.Modify(true);
                    NoUpdated += 1;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Message('Antal uppdaterade rader %1', NoUpdated);
            end;

            trigger OnPreDataItem()
            begin
                ProgressBox.Open(Text000);
                ProgressBox.Update(1, 'Uppdaterar LB Girotyp');
                NoOfRec := VendorBankAccount.Count;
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

    var
        VendorBankAccount: Record "Vendor Bank Account";
        VendorBankAccount2: Record "Vendor Bank Account";
        ProgressBox: Dialog;
        i: Integer;
        NewProgress: Integer;
        NoOfRec: Integer;
        NoUpdated: Integer;
        Progress: Integer;
        Text000: label '#1###################################### \Progress            @2@@@@@@@@@@@@@@@@@@';
}

