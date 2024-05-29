pageextension 50132 "GOT ResourceListExt" extends "Resource List"
{
    layout
    {

    }
    actions
    {
        addafter("Resource Register")
        {
            action("GOT AddResourceCapacity")
            {
                ApplicationArea = Jobs;
                Caption = 'Add Resource Capacity';
                Image = "Report";
                //The property 'PromotedCategory' can only be set IF the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = report "GOT Add Resource Capacity";
            }
        }
    }
}

