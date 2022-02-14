#pragma implicitwith disable
PageExtension 50128 "GOT GeneralLedgerEntriesExt" extends "General Ledger Entries"
{
    layout
    {

        addafter("PEB GetSourceName")
        {
            field(CurrencyAmount; Rec."GOT Currency Amount")
            {
                ApplicationArea = Basic, Suite;
            }
            field(GetCurrencyFactor; Rec.GetCurrencyFactor())
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Currency Factor';
            }
            field(CurrencyCode; Rec."GOT Currency Code")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        //EVVM<<
        // addafter("PEB Exclude from Accrual Repo.")
        // {
        //     field(HasAttachments; HasAttachmentPostedDoc("Document Type", "Document No."))
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Has Attachments';
        //     }
        // }
        //EVVM>>
        addbefore("Entry No.")
        {
            field(HasAttachments; HasAttachmentPostedDoc(Rec."Document Type", Rec."Document No."))
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Has Attachments';
            }
        }
        addafter("Entry No.")
        {
            field(ExternalDocumentNo; Rec."External Document No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    //EVVM Exflow Addon Actions 
    // actions
    // {
    //     //addafter("Exclude from Accrual Report")EVVM
    //     addlast(IncomingDocument)
    //     {
    //         separator("")
    //         {
    //         }
    //         action("GOT ShowDocument")
    //         {
    //             ApplicationArea = Basic, Suite;
    //             Caption = '&Show Document';
    //             Image = Document;
    //             ShortCutKey = 'Ctrl+I';

    //             trigger OnAction()
    //             begin
    //                 // ExFlow
    //                 ExFlow.ShowImagePostedDoc("Document Type", "Document No.");
    //                 ExFlow.
    //             end;
    //         }
    //         action("GOT AttachedFiles")
    //         {
    //             ApplicationArea = Basic, Suite;
    //             Caption = 'Attached Fil&es';
    //             Image = Documents;
    //             ShortCutKey = 'Ctrl+B';

    //             trigger OnAction()
    //             begin
    //                 // ExFlow
    //                 ExFlow.ShowAttachmentPostedDoc("Document Type", "Document No.");
    //             end;
    //         }
    //     }
    // }

    var

    local procedure HasAttachmentPostedDoc(DocType: Enum "Gen. Journal Document Type"; DocNo: Code[20]): Boolean
    var
        PostedExDoc: Record "EX Posted Document";
    begin
        IF not PostedExDoc.ReadPermission() THEN
            exit(false);

        PostedExDoc.Reset();
        PostedExDoc.SetCurrentkey("Document No.");
        case DocType of
            Doctype::Invoice:
                PostedExDoc.SetRange("Document Type", PostedExDoc."document type"::"Posted Invoice");
            Doctype::"Credit Memo":
                PostedExDoc.SetRange("Document Type", PostedExDoc."document type"::"Posted Credit Memo");
            else
                exit(false);
        end;

        PostedExDoc.SetRange("Document No.", DocNo);
        IF not PostedExDoc.FindFirst() THEN
            exit(false)
        else begin
            PostedExDoc.CalcFields("Has Attachments");
            exit(PostedExDoc."Has Attachments");
        end;
    end;
}

#pragma implicitwith restore

