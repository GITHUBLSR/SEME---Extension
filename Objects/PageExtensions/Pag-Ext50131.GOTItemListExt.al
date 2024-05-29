#pragma implicitwith disable
pageextension 50131 "GOT ItemListExt" extends "Item List"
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

}

#pragma implicitwith restore

