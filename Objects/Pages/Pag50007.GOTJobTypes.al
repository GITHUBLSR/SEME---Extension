/// <summary>
/// EVLSR #58564 050924 Page GOT Job Types (ID 50007).
/// </summary>

page 50007 "GOT Job Types"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Job Types';
    SourceTable = "GOT Job Type";

    layout
    {
        area(Content)
        {
            group(Repeater)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}