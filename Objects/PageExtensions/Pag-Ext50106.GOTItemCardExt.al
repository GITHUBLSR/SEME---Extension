#pragma implicitwith disable
PageExtension 50106 "GOT ItemCardExt" extends "Item Card"
{
    layout
    {

        addafter(Description)
        {
            field(Description2; Rec."Description 2")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    actions
    {

    }
}

#pragma implicitwith restore

