#pragma implicitwith disable
page 50050 "GOT WF Record Change FactBox"
{
    // DR-1001 190507 MAHCHI New Object

    Caption = 'Change Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Workflow Record Change Archive";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("<FCaption>"; FCaption)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Field Caption';
                }
                field(NewValue; Rec."New Value")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(OldValue; Rec."Old Value")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        FCaption := '';
        if Rec."Table No." <> 0 then begin
            RecRef.Open(Rec."Table No.");
            FRef := RecRef.Field(Rec."Field No.");
            FCaption := CopyStr(FRef.Caption(), 1, 30);
            RecRef.Close();

        end;
    end;

    var
        RecRef: RecordRef;
        FRef: FieldRef;
        FCaption: Text[30];
}

#pragma implicitwith restore

