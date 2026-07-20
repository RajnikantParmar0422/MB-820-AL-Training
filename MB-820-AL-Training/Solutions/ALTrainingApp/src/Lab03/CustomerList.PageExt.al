// Lab 3 — Page extension on the standard Customer List.
//  - adds the Favourite Course column to the grid (anchor: Control1 repeater)
//  - adds a promoted "Courses" action that opens our Course List page
pageextension 50112 "Customer List Training Ext" extends "Customer List"
{
    layout
    {
        addlast(Control1)
        {
            field("Favourite Course Code"; Rec."Favourite Course Code")
            {
                ApplicationArea = All;
                ToolTip = 'The course this customer is most interested in.';
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action("Open Course List")
            {
                ApplicationArea = All;
                Caption = 'Courses';
                Image = Job;
                ToolTip = 'Opens the training course catalog.';
                RunObject = page "Course List";
            }
        }
        addlast(Promoted)
        {
            actionref("Open Course List_Promoted"; "Open Course List")
            {
            }
        }
    }
}
